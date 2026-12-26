import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:routed_auth/routed_auth.dart';
import 'package:routed_core/routed_core.dart';

import 'request_context.dart';

/// `POST /api/session`: exchanges a Bearer-resolved Appwrite identity for
/// a Routed session (the session cookie is written by the session
/// middleware). Requires the auth middleware to have resolved a profile.
Future<Response> handleCreateSession(EngineContext ctx) async {
  final profile = ctx.get<UserProfile>(userAttributeKey);
  final principal = ctx.get<AuthPrincipal>(principalAttributeKey);
  if (profile == null || principal == null) {
    return ctx.json({
      'error': 'unauthorized',
    }, statusCode: HttpStatus.unauthorized);
  }
  await SessionAuth.login(ctx, principal);
  return ctx.json(profile.toJson(), statusCode: HttpStatus.created);
}

/// `DELETE /api/session`: ends the Routed session (logout).
Future<Response> handleDestroySession(EngineContext ctx) async {
  await SessionAuth.logout(ctx);
  ctx.response.statusCode = HttpStatus.noContent;
  return ctx.response;
}
