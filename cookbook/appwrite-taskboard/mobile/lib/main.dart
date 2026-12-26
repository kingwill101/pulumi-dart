import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'appwrite_auth.dart';
import 'config.dart';
import 'http_client.dart';

void main() {
  runApp(const TaskboardMobileApp());
}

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

class TaskboardMobileApp extends StatelessWidget {
  const TaskboardMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Appwrite Taskboard',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFFE0245E),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

/// Email/password sign-in against Appwrite, followed by verification of the
/// resulting JWT against the taskboard server's `GET /api/me` and the
/// signed-in user's tasks via `/api/tasks` — the same flow as the Jaspr
/// web shell, using the shared package's contracts.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _taskController = TextEditingController();
  bool _busy = false;
  String? _error;
  UserProfile? _profile;
  String? _serverMessage;

  /// Kept across sign-in/sign-out so the gateway's client retains the
  /// Appwrite session captured at sign-in.
  AppwriteAuthGateway? _gateway;

  String? _jwt;
  List<Task> _tasks = const [];
  String? _tasksError;
  bool _taskBusy = false;

  TaskboardApi _api() => TaskboardApi(mobileConfig(), httpSend: _sendHttp);

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  /// Restores a Routed session from its cookie after a refresh:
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _taskController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final config = mobileConfig();
      final gateway = _gateway ??= AppwriteAuthGateway(config);
      final profile = await gateway.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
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
      if (!mounted) return;
      setState(() {
        _tasks = tasks;
        _tasksError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _tasksError = 'Could not load tasks: $e');
    }
  }

  Future<void> _addTask() async {
    final jwt = _jwt;
    final title = _taskController.text.trim();
    if (jwt == null || title.isEmpty || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      final task = await _api().createTask(jwt, title);
      if (!mounted) return;
      setState(() {
        _tasks = [..._tasks, task];
        _taskController.clear();
        _tasksError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _tasksError = 'Could not add task: $e');
    } finally {
      if (mounted) setState(() => _taskBusy = false);
    }
  }

  Future<void> _setCompleted(Task task, bool completed) async {
    final jwt = _jwt;
    if (jwt == null || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      final updated = await _api().setTaskCompleted(jwt, task.id, completed);
      if (!mounted) return;
      setState(() {
        _tasks = [for (final t in _tasks) t.id == updated.id ? updated : t];
        _tasksError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _tasksError = 'Could not update task: $e');
    } finally {
      if (mounted) setState(() => _taskBusy = false);
    }
  }

  Future<void> _deleteTask(Task task) async {
    final jwt = _jwt;
    if (jwt == null || _taskBusy) return;
    setState(() => _taskBusy = true);
    try {
      await _api().deleteTask(jwt, task.id);
      if (!mounted) return;
      setState(() {
        _tasks = _tasks.where((t) => t.id != task.id).toList();
        _tasksError = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _tasksError = 'Could not delete task: $e');
    } finally {
      if (mounted) setState(() => _taskBusy = false);
    }
  }

  Future<void> _signOut() async {
    try {
      await _api().endSession(_jwt);
    } catch (_) {
      // The Routed session may already be gone; continue signing out.
    }
    try {
      await (_gateway ?? AppwriteAuthGateway(mobileConfig())).signOut();
    } catch (_) {
      // The session may already be gone; clear local state regardless.
    }
    if (!mounted) return;
    setState(() {
      _profile = null;
      _serverMessage = null;
      _passwordController.clear();
      _jwt = null;
      _tasks = const [];
      _tasksError = null;
      _taskController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Appwrite Taskboard')),
      body: Container(
        color: cs.surfaceContainerLowest,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: profile == null
                  ? _buildLogin(context)
                  : _buildTasks(context, profile),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogin(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Welcome back',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Sign in to sync your tasks between web and mobile.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    prefixIcon: const Icon(Icons.mail_outline),
                    border: border,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: border,
                  ),
                ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(_error!, style: TextStyle(color: cs.error)),
                ],
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _busy ? null : _signIn,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(_busy ? 'Signing in…' : 'Sign in'),
                ),
                const SizedBox(height: 12),
                Text(
                  'Demo login: $_demoEmail · $_demoPassword',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _emailController.text = _demoEmail;
                    _passwordController.text = _demoPassword;
                  },
                  child: const Text('Use demo login'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTasks(BuildContext context, UserProfile profile) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Your tasks',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Signed in as ${profile.name} (${profile.email})',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: cs.onSurfaceVariant,
          ),
        ),
        if (_serverMessage != null) ...[
          const SizedBox(height: 2),
          Text(
            _serverMessage!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _taskController,
                decoration: InputDecoration(
                  labelText: 'New task',
                  prefixIcon: const Icon(Icons.add_task),
                  border: border,
                ),
                onSubmitted: (_) => _addTask(),
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _taskBusy ? null : _addTask,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              child: const Text('Add'),
            ),
          ],
        ),
        if (_tasksError != null) ...[
          const SizedBox(height: 8),
          Text(_tasksError!, style: TextStyle(color: cs.error)),
        ],
        const SizedBox(height: 12),
        Expanded(
          child: _tasks.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.checklist,
                        size: 48,
                        color: cs.onSurfaceVariant,
                      ),
                      const SizedBox(height: 12),
                      const Text('No tasks yet. Add your first one above.'),
                    ],
                  ),
                )
              : ListView(
                  children: [
                    for (final task in _tasks)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: CheckboxListTile(
                            title: Text(
                              task.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                decoration: task.completed
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: task.completed
                                    ? cs.onSurfaceVariant
                                    : null,
                              ),
                            ),
                            value: task.completed,
                            onChanged: _taskBusy
                                ? null
                                : (value) =>
                                      _setCompleted(task, value ?? false),
                            secondary: IconButton(
                              icon: const Icon(Icons.delete),
                              tooltip: 'Delete',
                              onPressed: _taskBusy
                                  ? null
                                  : () => _deleteTask(task),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 16),
        OutlinedButton(onPressed: _signOut, child: const Text('Sign out')),
      ],
    );
  }
}
