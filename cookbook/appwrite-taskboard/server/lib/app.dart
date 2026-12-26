/// Taskboard server (Routed): auth, tasks, and engine composition.
///
/// Implementation lives under `lib/src/`, scoped by concern:
///
/// - `src/config/` — CORS origins
/// - `src/auth/` — Appwrite JWT verification, auth middleware, guard,
///   session store/handlers, request-context helpers
/// - `src/tasks/` — task store contract + Appwrite implementation, handlers
/// - `src/handlers/` — cross-cutting handlers (e.g. `GET /api/me`)
/// - `src/routes.dart` — route registration
/// - `src/engine.dart` — the composition root (`createEngine`)
///
/// This library is the public surface used by `bin/app.dart` and tests.
library;

export 'src/auth/middleware.dart' show appwriteJwtAuthMiddleware;
export 'src/auth/session_verifier.dart';
export 'src/auth/verifier_provider.dart';
export 'src/config/cors_origins.dart';
export 'src/engine.dart';
export 'src/tasks/appwrite_task_store.dart';
export 'src/tasks/store_provider.dart';
export 'src/tasks/task_store.dart';
