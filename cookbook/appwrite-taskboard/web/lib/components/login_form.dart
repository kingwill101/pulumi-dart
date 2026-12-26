import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../appwrite_auth.dart';
import '../config.dart';
import '../constants/theme.dart';
import '../http_client.dart';

/// Seeded demo account shown on the login screen (demo only — not a
/// registration flow).
const _demoEmail = 'demo@example.com';
const _demoPassword = 'Demo-Taskboard-2026!';

/// Adapts package:http to the shared package's [HttpSend] signature, using
/// a credentialed client so the Routed session cookie is carried.
Future<(int, String)> _sendHttp(
  String method,
  Uri url,
  Map<String, String> headers,
  String? body,
) async {
  final client = createHttpClient();
  try {
    final request = http.Request(method, url)..headers.addAll(headers);
    if (body != null) request.body = body;
    final response = await http.Response.fromStream(await client.send(request));
    return (response.statusCode, response.body);
  } finally {
    client.close();
  }
}

/// Email/password sign-in against Appwrite, followed by verification of the
/// resulting JWT against the taskboard server's `GET /api/me`, then the
/// signed-in user's tasks via the server's `/api/tasks` routes.
class LoginForm extends StatefulComponent {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => LoginFormState();
}

class LoginFormState extends State<LoginForm> {
  String _email = '';
  String _password = '';
  bool _busy = false;
  String? _error;
  UserProfile? _profile;
  String? _serverMessage;

  /// Kept across sign-in/sign-out so the gateway's client retains the
  /// Appwrite fallback cookies captured at sign-in.
  AppwriteAuthGateway? _gateway;

  String? _jwt;
  List<Task> _tasks = const [];
  String? _tasksError;
  String _newTitle = '';
  bool _taskBusy = false;

  TaskboardApi _api() => TaskboardApi(webConfig(), httpSend: _sendHttp);

  @override
  void initState() {
    super.initState();
    if (kIsWeb) _restoreSession();
  }

  /// Restores a Routed session from its cookie after a page refresh:
  /// `GET /api/me` with credentials identifies the signed-in user.
  Future<void> _restoreSession() async {
    try {
      final verified = await _api().me(null);
      if (!mounted) return;
      setState(() {
        _profile = verified;
        _serverMessage = 'Server verified ${verified.email} via /api/me';
      });
      await _loadTasks();
    } catch (_) {
      // No (valid) session cookie: stay signed out.
    }
  }

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final config = webConfig();
      final gateway = _gateway ??= AppwriteAuthGateway(config);
      final profile = await gateway.signIn(email: _email, password: _password);
      final jwt = await gateway.createJwt();
      final verified = await _api().establishSession(jwt);
      setState(() {
        _profile = profile;
        _jwt = jwt;
        _serverMessage = 'Server verified ${verified.email} via /api/me';
      });
      await _loadTasks();
    } catch (e) {
      setState(() => _error = 'Sign-in failed: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _loadTasks() async {
    try {
      final tasks = await _api().listTasks(_jwt);
      setState(() {
        _tasks = tasks;
        _tasksError = null;
      });
    } catch (e) {
      setState(() => _tasksError = 'Could not load tasks: $e');
    }
  }

  Future<void> _addTask() async {
    final jwt = _jwt;
    final title = _newTitle.trim();
    if (jwt == null || title.isEmpty || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      final task = await _api().createTask(jwt, title);
      setState(() {
        _tasks = [..._tasks, task];
        _newTitle = '';
        _tasksError = null;
      });
    } catch (e) {
      setState(() => _tasksError = 'Could not add task: $e');
    } finally {
      setState(() => _taskBusy = false);
    }
  }

  Future<void> _toggleTask(Task task) async {
    final jwt = _jwt;
    if (jwt == null || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      final updated = await _api().setTaskCompleted(jwt, task.id, !task.completed);
      setState(() {
        _tasks = [
          for (final t in _tasks) t.id == updated.id ? updated : t,
        ];
        _tasksError = null;
      });
    } catch (e) {
      setState(() => _tasksError = 'Could not update task: $e');
    } finally {
      setState(() => _taskBusy = false);
    }
  }

  Future<void> _deleteTask(Task task) async {
    final jwt = _jwt;
    if (jwt == null || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      await _api().deleteTask(jwt, task.id);
      setState(() {
        _tasks = _tasks.where((t) => t.id != task.id).toList();
        _tasksError = null;
      });
    } catch (e) {
      setState(() => _tasksError = 'Could not delete task: $e');
    } finally {
      setState(() => _taskBusy = false);
    }
  }

  Future<void> _signOut() async {
    try {
      await _api().endSession(_jwt);
    } catch (_) {
      // The Routed session may already be gone; continue signing out.
    }
    try {
      await (_gateway ?? AppwriteAuthGateway(webConfig())).signOut();
    } catch (_) {
      // The session may already be gone; clear local state regardless.
    }
    setState(() {
      _profile = null;
      _serverMessage = null;
      _password = '';
      _jwt = null;
      _tasks = const [];
      _tasksError = null;
      _newTitle = '';
    });
  }

  @override
  Component build(BuildContext context) {
    final profile = _profile;
    if (profile != null) {
      return div(classes: 'login-form', [
        p([.text('Signed in as ${profile.name} (${profile.email})')]),
        if (_serverMessage != null) p([.text(_serverMessage!)]),
        div(classes: 'task-form', [
          input<String>(
            type: .text,
            value: _newTitle,
            attributes: {'placeholder': 'New task'},
            onInput: (value) => setState(() => _newTitle = value),
          ),
          button(classes: 'btn-primary', onClick: _addTask, [
            .text(_taskBusy ? 'Working…' : 'Add task'),
          ]),
        ]),
        if (_tasksError != null) p(classes: 'error', [.text(_tasksError!)]),
        if (_tasks.isEmpty)
          p(classes: 'empty', [.text('No tasks yet. Add your first one above.')])
        else
          for (final task in _tasks)
            div(classes: 'task-row', [
              span(
                classes: task.completed ? 'task-title done' : 'task-title',
                [.text('${task.completed ? '☑' : '☐'} ${task.title}')],
              ),
              button(classes: 'btn-secondary', onClick: () => _toggleTask(task), [
                .text(task.completed ? 'Reopen' : 'Complete'),
              ]),
              button(classes: 'btn-secondary', onClick: () => _deleteTask(task), [
                .text('Delete'),
              ]),
            ]),
        button(classes: 'btn-ghost', onClick: _signOut, [.text('Sign out')]),
      ]);
    }
    return div(classes: 'login-form', [
      label([.text('Email')]),
      input<String>(
        type: .email,
        value: _email,
        attributes: {'autocomplete': 'email'},
        onInput: (value) => setState(() => _email = value),
      ),
      label([.text('Password')]),
      input<String>(
        type: .password,
        value: _password,
        attributes: {'autocomplete': 'current-password'},
        onInput: (value) => setState(() => _password = value),
      ),
      if (_error != null) p(classes: 'error', [.text(_error!)]),
      button(classes: 'btn-primary', onClick: _signIn, [
        .text(_busy ? 'Signing in…' : 'Sign in'),
      ]),
      p(classes: 'demo-hint', [
        .text('Demo login: $_demoEmail · $_demoPassword'),
      ]),
      button(
        classes: 'btn-ghost',
        onClick: () => setState(() {
          _email = _demoEmail;
          _password = _demoPassword;
        }),
        [.text('Use demo login')],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.login-form', [
      css('&').styles(
        display: .flex,
        flexDirection: .column,
        gap: .all(1.em),
        width: 100.percent,
        maxWidth: 34.rem,
        boxSizing: .borderBox,
        padding: .all(1.75.rem),
        radius: .all(.circular(16.px)),
        backgroundColor: Colors.white,
        border: .all(color: borderColor, width: 1.px),
      ),
      css('label').styles(
        fontSize: 0.8.rem,
        fontWeight: .w700,
        color: mutedColor,
      ),
      css('input').styles(
        padding: .symmetric(vertical: 0.8.em, horizontal: 1.em),
        border: .all(color: borderColor, width: 1.px),
        radius: .all(.circular(10.px)),
        backgroundColor: const Color('#F8FAFC'),
        fontSize: 1.rem,
      ),
      css('button').styles(
        padding: .symmetric(vertical: 0.7.em, horizontal: 1.1.em),
        radius: .all(.circular(10.px)),
        cursor: .pointer,
        fontSize: 0.95.rem,
        fontWeight: .w700,
      ),
      css('button.btn-primary').styles(
        backgroundColor: accentColor,
        color: Colors.white,
        border: .all(color: accentColor, width: 1.px),
      ),
      css('button.btn-secondary').styles(
        backgroundColor: Colors.white,
        color: primaryColor,
        border: .all(color: borderColor, width: 1.px),
      ),
      css('button.btn-ghost').styles(
        backgroundColor: const Color('#0000'),
        color: mutedColor,
        border: .all(color: const Color('#0000'), width: 1.px),
      ),
      css('.demo-hint').styles(
        color: mutedColor,
        fontSize: 0.85.rem,
        textAlign: .center,
        margin: .only(top: 0.25.em),
      ),
      css('.error').styles(
        backgroundColor: const Color('#FEF2F2'),
        color: const Color('#B00020'),
        padding: .symmetric(vertical: 0.75.em, horizontal: 1.em),
        radius: .all(.circular(10.px)),
      ),
      css('.empty').styles(
        color: mutedColor,
        textAlign: .center,
        padding: .symmetric(vertical: 1.em),
      ),
      css('.task-form', [
        css('&').styles(display: .flex, gap: .all(0.75.em)),
        css('input').styles(flex: const Flex(grow: 1)),
      ]),
      css('.task-row', [
        css('&').styles(
          display: .flex,
          alignItems: .center,
          gap: .all(0.75.em),
          padding: .symmetric(vertical: 0.75.em, horizontal: 1.em),
          radius: .all(.circular(12.px)),
          backgroundColor: const Color('#F8FAFC'),
          border: .all(color: borderColor, width: 1.px),
        ),
        css('.task-title').styles(flex: const Flex(grow: 1), fontSize: 1.rem),
        css('.task-title.done').styles(
          color: mutedColor,
          textDecoration: TextDecoration(line: .lineThrough),
        ),
      ]),
    ]),
  ];
}
