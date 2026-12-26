import 'package:routed_core/routed_core.dart';
import 'package:routed_validation/routed_validation.dart';

import '../auth/request_context.dart';
import 'task_store.dart';

/// HTTP handlers for the `/api/tasks` routes, scoped to the caller.
///
/// The [TaskStore] is injected by Routed's container (registered by
/// `TaskStoreServiceProvider`) and resolved per request via
/// `ctx.container.make<TaskStore>()` — handlers never receive it through
/// constructor or route parameters.
class TaskHandlers {
  const TaskHandlers();

  Future<TaskStore> _store(EngineContext ctx) =>
      ctx.container.make<TaskStore>();

  /// `GET /api/tasks`
  Future<Response> list(EngineContext ctx) async {
    final tasks = await (await _store(ctx)).listTasks(currentUser(ctx).id);
    return ctx.json({'tasks': tasks.map((t) => t.toJson()).toList()});
  }

  /// `POST /api/tasks`
  Future<Response> create(EngineContext ctx) async {
    await ctx.validate({'title': 'required|string'});
    final data = await ctx.bind<Map<String, dynamic>>({});
    final title = data['title'] as String;
    if (title.trim().isEmpty) {
      throw ValidationError({
        'title': ['The title field is required.'],
      });
    }
    final task = await (await _store(ctx))
        .createTask(userId: currentUser(ctx).id, title: title);
    return ctx.json(task.toJson(), statusCode: HttpStatus.created);
  }

  /// `PATCH /api/tasks/{id:objectId}`
  Future<Response> update(EngineContext ctx) async {
    // Auto-cast by Routed's `objectId` param type (see
    // routing/param_types_provider.dart); the route only matches valid IDs.
    final taskId = ctx.mustGetParam<String>('id');
    await ctx.validate({'completed': 'required|boolean'});
    final data = await ctx.bind<Map<String, dynamic>>({});
    final completed = data['completed'] as bool;
    try {
      final task = await (await _store(ctx)).setTaskCompleted(
        userId: currentUser(ctx).id,
        taskId: taskId,
        completed: completed,
      );
      return ctx.json(task.toJson());
    } on TaskNotFoundException {
      return ctx.json({
        'error': 'task not found',
      }, statusCode: HttpStatus.notFound);
    }
  }

  /// `DELETE /api/tasks/{id:objectId}`
  Future<Response> delete(EngineContext ctx) async {
    final taskId = ctx.mustGetParam<String>('id');
    try {
      await (await _store(ctx))
          .deleteTask(userId: currentUser(ctx).id, taskId: taskId);
    } on TaskNotFoundException {
      return ctx.json({
        'error': 'task not found',
      }, statusCode: HttpStatus.notFound);
    }
    ctx.response.statusCode = HttpStatus.noContent;
    return ctx.response;
  }
}
