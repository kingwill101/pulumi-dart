import 'package:routed_core/routed_core.dart';

import 'appwrite_task_store.dart';
import 'task_store.dart';

/// Registers a [TaskStore] instance in the Routed container.
///
/// Handlers resolve the store with `ctx.container.make<TaskStore>()`
/// instead of receiving it through constructor/route parameters; the
/// instance is supplied once, at the composition root (see `bin/app.dart`
/// and the tests).
class TaskStoreServiceProvider extends ServiceProvider {
  TaskStoreServiceProvider(this._store);

  final TaskStore _store;

  @override
  void register(Container container) {
    container.instance<TaskStore>(_store);
  }
}

/// [TaskStoreServiceProvider] for the Appwrite-backed store, bound from
/// the server's endpoint/project/credential/table configuration.
class AppwriteTaskStoreProvider extends TaskStoreServiceProvider {
  AppwriteTaskStoreProvider({
    required String endpoint,
    required String projectId,
    required String apiKey,
    required String databaseId,
    required String tableId,
  }) : super(
         AppwriteTaskStore(
           endpoint: endpoint,
           projectId: projectId,
           apiKey: apiKey,
           databaseId: databaseId,
           tableId: tableId,
         ),
       );
}
