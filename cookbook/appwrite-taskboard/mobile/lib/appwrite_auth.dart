import 'package:appwrite/appwrite.dart' as aw;
import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';

/// [AuthGateway] backed by the Appwrite Flutter package (`appwrite`).
///
/// The server and web shells use `dart_appwrite` instead: it is pure Dart,
/// while `appwrite` 29.x pulls in Flutter (`dart:ui`) types that cannot
/// compile into a Jaspr bundle or a plain Dart VM server.
class AppwriteAuthGateway implements AuthGateway {
  AppwriteAuthGateway(this.config) {
    _client = aw.Client()
        .setEndpoint(config.endpoint)
        .setProject(config.projectId);
    _account = aw.Account(_client);
  }

  final AppwriteTaskboardConfig config;
  late final aw.Client _client;
  late final aw.Account _account;

  @override
  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    final session = await _account.createEmailPasswordSession(
      email: email,
      password: password,
    );
    // Browser session responses carry an empty `secret`, so only present it
    // when Appwrite actually returned one; otherwise the SDK's own
    // session-cookie/fallback-cookie handling carries the session (the
    // Jaspr web shell's SDK lacks that handling — see its gateway).
    if (session.secret.isNotEmpty) {
      _client.setSession(session.secret);
    }
    final user = await _account.get();
    return UserProfile(id: user.$id, name: user.name, email: user.email);
  }

  @override
  Future<String> createJwt() async => (await _account.createJWT()).jwt;

  @override
  Future<UserProfile?> currentUser() async {
    try {
      final user = await _account.get();
      return UserProfile(id: user.$id, name: user.name, email: user.email);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> signOut() => _account.deleteSession(sessionId: 'current');
}
