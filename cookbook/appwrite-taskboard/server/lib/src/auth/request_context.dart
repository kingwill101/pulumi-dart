import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:routed_auth/routed_auth.dart';
import 'package:routed_core/routed_core.dart';

/// Request attribute keys written by the auth middleware
/// (`auth/middleware.dart`).
const userAttributeKey = 'taskboard.user';
const principalAttributeKey = 'taskboard.principal';

/// The authenticated principal for this request: the Routed session
/// principal when present, otherwise the Bearer-resolved one.
AuthPrincipal? principalOf(EngineContext ctx) =>
    SessionAuth.current(ctx) ?? ctx.get<AuthPrincipal>(principalAttributeKey);

/// The authenticated user: the Bearer-resolved profile when present,
/// otherwise reconstructed from the session principal.
UserProfile currentUser(EngineContext ctx) {
  final profile = ctx.get<UserProfile>(userAttributeKey);
  if (profile != null) return profile;
  final principal = principalOf(ctx)!;
  return UserProfile(
    id: principal.id,
    name: principal.attributes['name'] as String? ?? '',
    email: principal.attributes['email'] as String? ?? '',
  );
}
