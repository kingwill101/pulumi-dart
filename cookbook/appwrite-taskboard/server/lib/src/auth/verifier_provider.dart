import 'package:routed_core/routed_core.dart';

import 'session_verifier.dart';

/// Registers a [SessionVerifier] in the Routed container.
///
/// The auth middleware resolves the verifier with
/// `ctx.container.make<SessionVerifier>()` per request instead of
/// capturing one through constructor parameters; the instance is supplied
/// once, at the composition root (see `bin/app.dart` and the tests).
class SessionVerifierServiceProvider extends ServiceProvider {
  SessionVerifierServiceProvider(this._verifier);

  /// Binds a verifier for the given Appwrite endpoint/project.
  SessionVerifierServiceProvider.appwrite({
    required String endpoint,
    required String projectId,
  }) : _verifier = SessionVerifier(endpoint: endpoint, projectId: projectId);

  final SessionVerifier _verifier;

  @override
  void register(Container container) {
    container.instance<SessionVerifier>(_verifier);
  }
}
