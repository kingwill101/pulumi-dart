import 'package:appwrite_taskboard_shared/appwrite_taskboard_shared.dart';
import 'package:dart_appwrite/dart_appwrite.dart' as aw;

/// Verifies Appwrite JWTs by asking Appwrite who the token belongs to.
///
/// The taskboard server is the trusted side of the stack: clients sign in
/// directly against Appwrite, then present a short-lived Appwrite JWT
/// (see `Account.createJWT`) to this server, which resolves it to a user
/// profile with the Appwrite API and exchanges it for a Routed session
/// (see `POST /api/session`). The server API key never leaves the server.
class SessionVerifier {
  SessionVerifier({required this.endpoint, required this.projectId});

  final String endpoint;
  final String projectId;

  Future<UserProfile> verify(String jwt) async {
    final client = aw.Client()
        .setEndpoint(endpoint)
        .setProject(projectId)
        .setJWT(jwt);
    final user = await aw.Account(client).get();
    return UserProfile(id: user.$id, name: user.name, email: user.email);
  }
}
