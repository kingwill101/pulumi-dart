import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:dart_appwrite/dart_appwrite.dart' as aw;
import 'package:dart_appwrite/models.dart' as aw_models;

import 'task_store.dart';

/// [TaskStore] backed by Appwrite TablesDB (package:dart_appwrite) using
/// the server's API key.
class AppwriteTaskStore implements TaskStore {
  AppwriteTaskStore({
    required this.endpoint,
    required this.projectId,
    required this.apiKey,
    required this.databaseId,
    required this.tableId,
  }) : _tablesDB = aw.TablesDB(
         aw.Client().setEndpoint(endpoint).setProject(projectId).setKey(apiKey),
       );

  final String endpoint;
  final String projectId;
  final String apiKey;
  final String databaseId;
  final String tableId;
  final aw.TablesDB _tablesDB;

  @override
  Future<List<Task>> listTasks(String userId) async {
    final rows = await _tablesDB.listRows(
      databaseId: databaseId,
      tableId: tableId,
      queries: [
        aw.Query.equal('userId', userId),
        aw.Query.orderAsc('\$createdAt'),
        aw.Query.limit(100),
      ],
    );
    return rows.rows.map(_taskFromRow).toList();
  }

  @override
  Future<Task> createTask({
    required String userId,
    required String title,
  }) async {
    final role = aw.Role.user(userId);
    final row = await _tablesDB.createRow(
      databaseId: databaseId,
      tableId: tableId,
      rowId: aw.ID.unique(),
      data: {'title': title.trim(), 'completed': false, 'userId': userId},
      // Row security: only the owner may read/update/delete this row via
      // client access. The table-level `create("users")` permission (see
      // infra) gates creation by signed-in users.
      permissions: [
        aw.Permission.read(role),
        aw.Permission.update(role),
        aw.Permission.delete(role),
      ],
    );
    return _taskFromRow(row);
  }

  @override
  Future<Task> setTaskCompleted({
    required String userId,
    required String taskId,
    required bool completed,
  }) async {
    await _ownedRow(userId, taskId);
    final row = await _tablesDB.updateRow(
      databaseId: databaseId,
      tableId: tableId,
      rowId: taskId,
      data: {'completed': completed},
    );
    return _taskFromRow(row);
  }

  @override
  Future<void> deleteTask({
    required String userId,
    required String taskId,
  }) async {
    await _ownedRow(userId, taskId);
    await _tablesDB.deleteRow(
      databaseId: databaseId,
      tableId: tableId,
      rowId: taskId,
    );
  }

  /// Fetches a task and verifies the caller owns it.
  Future<Task> _ownedRow(String userId, String taskId) async {
    final aw_models.Row row;
    try {
      row = await _tablesDB.getRow(
        databaseId: databaseId,
        tableId: tableId,
        rowId: taskId,
      );
    } on aw.AppwriteException catch (e) {
      if (e.code == 404) throw const TaskNotFoundException();
      rethrow;
    }
    final task = _taskFromRow(row);
    if (task.userId != userId) throw const TaskNotFoundException();
    return task;
  }

  Task _taskFromRow(aw_models.Row row) =>
      Task.fromJson({'\$id': row.$id, ...row.data});
}
