import 'dart:math';

import 'package:appwrite_taskboard_server/app.dart';
import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:mocktail/mocktail.dart';
import 'package:routed_core/routed_core.dart';

/// The user the fakes authenticate as.
const testUser = UserProfile(id: 'u1', name: 'Ada', email: 'ada@example.com');

/// Mocktail mock of the remote-boundary verifier: accepts only the JWT
/// `good-jwt` (as [testUser]), rejects everything else.
class MockSessionVerifier extends Mock implements SessionVerifier {}

/// A [MockSessionVerifier] stubbed for the `good-jwt` → [testUser] exchange.
MockSessionVerifier stubVerifier() {
  final mock = MockSessionVerifier();
  // Register the catch-all first: mocktail prefers the most recent
  // matching stub, so the specific good-token stub must come last.
  when(() => mock.verify(any())).thenThrow(StateError('invalid jwt'));
  when(() => mock.verify('good-jwt')).thenAnswer((_) async => testUser);
  return mock;
}

/// Mocktail mock of the task store, for interaction-style tests.
class MockTaskStore extends Mock implements TaskStore {}

/// Injects random failures into an inner store (chaos testing): each
/// operation throws with probability [failureRate] (seeded [random], so
/// runs are reproducible). Set [failureRate] to 0 to "heal" the store.
class ChaosTaskStore implements TaskStore {
  ChaosTaskStore(this._inner, {this.failureRate = 0.3, Random? random})
    : _random = random ?? Random(42);

  final TaskStore _inner;
  final Random _random;
  double failureRate;

  void _maybeFail() {
    if (_random.nextDouble() < failureRate) {
      throw StateError('chaos: remote store unavailable');
    }
  }

  @override
  Future<List<Task>> listTasks(String userId) async {
    _maybeFail();
    return _inner.listTasks(userId);
  }

  @override
  Future<Task> createTask({
    required String userId,
    required String title,
  }) async {
    _maybeFail();
    return _inner.createTask(userId: userId, title: title);
  }

  @override
  Future<Task> setTaskCompleted({
    required String userId,
    required String taskId,
    required bool completed,
  }) async {
    _maybeFail();
    return _inner.setTaskCompleted(
      userId: userId,
      taskId: taskId,
      completed: completed,
    );
  }

  @override
  Future<void> deleteTask({
    required String userId,
    required String taskId,
  }) async {
    _maybeFail();
    return _inner.deleteTask(userId: userId, taskId: taskId);
  }
}

/// In-memory [TaskStore] with 20-hex-digit IDs (Appwrite-shaped).
class FakeTaskStore implements TaskStore {
  final Map<String, List<Task>> _byUser = {};
  int _seq = 0;

  @override
  Future<List<Task>> listTasks(String userId) async =>
      List.of(_byUser[userId] ?? const []);

  @override
  Future<Task> createTask({
    required String userId,
    required String title,
  }) async {
    final task = Task(
      id: (++_seq).toString().padLeft(20, '0'),
      title: title.trim(),
      userId: userId,
    );
    (_byUser[userId] ??= []).add(task);
    return task;
  }

  @override
  Future<Task> setTaskCompleted({
    required String userId,
    required String taskId,
    required bool completed,
  }) async {
    final tasks = _byUser[userId] ?? const <Task>[];
    final index = tasks.indexWhere((t) => t.id == taskId);
    if (index < 0) throw const TaskNotFoundException();
    final updated = tasks[index].copyWith(completed: completed);
    tasks[index] = updated;
    return updated;
  }

  @override
  Future<void> deleteTask({
    required String userId,
    required String taskId,
  }) async {
    final tasks = _byUser[userId];
    if (tasks == null || !tasks.any((t) => t.id == taskId)) {
      throw const TaskNotFoundException();
    }
    tasks.removeWhere((t) => t.id == taskId);
  }
}

/// `Authorization: Bearer <jwt>` headers for the test transport.
Map<String, List<String>> authHeaders([String jwt = 'good-jwt']) => {
  'authorization': ['Bearer $jwt'],
};

/// Builds an engine wired with the fakes via Routed service providers.
Engine testEngine({TaskStore? store}) => createEngine(
  providers: [
    SessionVerifierServiceProvider(stubVerifier()),
    TaskStoreServiceProvider(store ?? FakeTaskStore()),
  ],
);
