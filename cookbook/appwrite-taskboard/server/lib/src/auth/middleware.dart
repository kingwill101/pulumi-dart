import 'package:routed_core/routed_core.dart';
import 'package:routed_auth/routed_auth.dart';

import 'request_context.dart';
import 'session_verifier.dart';

/// Authentication middleware: resolves the `Authorization: Bearer` Appwrite
/// JWT (when present and valid) to a user profile and stashes it and an
/// [AuthPrincipal] on the request context (see `request_context.dart`).
///
/// The [SessionVerifier] is injected by Routed's container (registered by
/// `SessionVerifierServiceProvider`, resolved per request via
/// `ctx.container.make`). Appwrite JWTs are verified by introspection
/// (`GET /account`), which routed_auth's local `jwtAuthentication` cannot
/// do, so identity resolution is the one piece of glue we own. Session
/// persistence is Routed's (`sessionMiddleware` + `SessionAuth`), and
/// authorization is Routed's guard (`auth/guard.dart`) on the `/api`
/// route group: a request is authenticated when either a valid Bearer JWT
/// or a Routed session principal is present.
Middleware appwriteJwtAuthMiddleware() {
  return (ctx, next) async {
    final authorization = ctx.request.header('authorization');
    final jwt = authorization.startsWith('Bearer ')
        ? authorization.substring('Bearer '.length).trim()
        : '';
    if (jwt.isNotEmpty) {
      try {
        final verifier = await ctx.container.make<SessionVerifier>();
        final profile = await verifier.verify(jwt);
        ctx.set(userAttributeKey, profile);
        ctx.set(
          principalAttributeKey,
          AuthPrincipal(
            id: profile.id,
            attributes: {'email': profile.email, 'name': profile.name},
          ),
        );
      } catch (_) {
        // Unauthenticated via Bearer; a session may still authenticate the
        // request, otherwise the guard denies it.
      }
    }
    return next();
  };
}
