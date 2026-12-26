import 'package:routed_auth/routed_auth.dart';
import 'package:routed_core/routed_core.dart';

import 'request_context.dart';

/// The guard gating the `/api` group: requires an authenticated principal
/// (session cookie or valid Bearer JWT), otherwise
/// 401 `{"error": "unauthorized"}`.
AuthGuard<EngineContext, Response> authenticatedGuard() {
  return requireAuthenticatedGuard<EngineContext, Response>(
    principalResolver: principalOf,
    onDenied: (ctx) => ctx.json({
      'error': 'unauthorized',
    }, statusCode: HttpStatus.unauthorized),
  );
}

/// A guard registry with the `authenticated` guard registered, for use
/// with Routed's `guardMiddleware`.
AuthGuardRegistry<EngineContext, Response> authenticatedGuardRegistry() {
  return AuthGuardRegistry<EngineContext, Response>()
    ..register('authenticated', authenticatedGuard());
}
