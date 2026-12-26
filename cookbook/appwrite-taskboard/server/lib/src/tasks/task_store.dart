import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';

/// Raised when a task does not exist or is not owned by the caller.
class TaskNotFoundException implements Exception {
  const TaskNotFoundException();
}

/// Task operations against the Appwrite `tasks` table, scoped to one user.
///
/// The store acts with the server's API key (trusted backend), so it must
/// enforce ownership itself: every operation is filtered to / checked
/// against the caller's user ID.
abstract interface class TaskStore {
  /// Lists [userId]'s tasks, oldest first.
  Future<List<Task>> listTasks(String userId);

  /// Creates a task owned by [userId] and returns the stored row.
  Future<Task> createTask({required String userId, required String title});

  /// Sets a task's completed flag; throws [TaskNotFoundException] when the
  /// task is missing or not owned by [userId].
  Future<Task> setTaskCompleted({
    required String userId,
    required String taskId,
    required bool completed,
  });

  /// Deletes a task; throws [TaskNotFoundException] when the task is
  /// missing or not owned by [userId].
  Future<void> deleteTask({required String userId, required String taskId});
}
