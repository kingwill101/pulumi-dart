import 'dart:io' show SameSite;

import 'package:routed_sessions/routed_sessions.dart';

/// The default session store: Routed's stateless encrypted-cookie store.
///
/// No server storage, and persistent across restarts/redeploys as long as
/// the cookie protection key is stable ([appKey], injected as the
/// `APP_KEY` site variable; when omitted, `SecureCookie` falls back to
/// the `APP_KEY` environment variable or a random per-process key). The
/// shells live on sibling `*.appwrite.network` subdomains, which are
/// cross-site (public-suffix isolation), so the cookie needs
/// `SameSite=None; Secure; Partitioned` (CHIPS) for browsers to store
/// and replay it on credentialed fetches.
SessionStore cookieSessionStore(String? appKey) {
  return SessionConfig.cookie(
    appKey: appKey,
    maxAge: const Duration(days: 7),
    options: SessionOptions(
      secure: true,
      httpOnly: true,
      sameSite: SameSite.none,
      partitioned: true,
      maxAge: const Duration(days: 7).inSeconds,
    ),
  ).store;
}
