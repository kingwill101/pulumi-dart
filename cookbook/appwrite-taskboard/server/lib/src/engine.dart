import 'package:routed_auth/routed_auth.dart';
import 'package:routed_core/routed_core.dart';
import 'package:routed_security/routed_security.dart';
import 'package:routed_sessions/routed_sessions.dart';

import 'auth/guard.dart';
import 'auth/middleware.dart';
import 'auth/session_store.dart';
import 'config/cors_origins.dart';
import 'routes.dart';
import 'routing/param_types_provider.dart';

/// Builds the taskboard API engine.
///
/// Application dependencies (the session verifier, the task store) are
/// registered in Routed's container by service providers supplied via
/// [providers] — e.g. `SessionVerifierServiceProvider` and
/// `AppwriteTaskStoreProvider` — and resolved by handlers/middleware at
/// request time. Nothing else is threaded through the call graph.
///
/// Middleware order (Routed's pipeline):
/// 1. CORS (routed_security) — credentialed, for the deployed shells
///    ([corsOrigins]).
/// 2. Sessions (routed_sessions cookie store, see `auth/session_store.dart`).
/// 3. Session hydration (`SessionAuth` middleware).
/// 4. Bearer resolution (`appwriteJwtAuthMiddleware`).
///
/// Routes are registered by `registerRoutes` (see `routes.dart`); the
/// `/api` data routes sit behind Routed's guard middleware.
Engine createEngine({
  List<String> corsOrigins = defaultCorsOrigins,
  SessionStore? sessionStore,
  String? sessionAppKey,
  List<ServiceProvider> providers = const [],
}) {
  final engine = Engine(
    providers: [...Engine.defaultProviders, ParamTypesProvider(), ...providers],
    middlewares: [
      corsMiddleware(
        CorsConfig(
          enabled: true,
          allowedOrigins: corsOrigins,
          allowedMethods: ['GET', 'POST', 'PATCH', 'DELETE', 'OPTIONS'],
          allowedHeaders: ['Authorization', 'Content-Type', 'Accept'],
          allowCredentials: true,
        ),
      ),
      sessionMiddleware(sessionStore ?? cookieSessionStore(sessionAppKey)),
      SessionAuth.instance.middleware(),
      appwriteJwtAuthMiddleware(),
    ],
  );

  registerRoutes(engine, guards: authenticatedGuardRegistry());
  return engine;
}
