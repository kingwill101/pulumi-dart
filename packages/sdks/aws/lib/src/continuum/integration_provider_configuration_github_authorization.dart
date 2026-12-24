// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationProviderConfigurationGithubAuthorization({
  /// Single-use OAuth authorization code returned by GitHub.
  required final pulumi.Input<String> authorizationCode,

  /// Redirect URL used to obtain the authorization code. Must start with `https://`. Defaults to the GitHub App's default redirect URL.
  final pulumi.Input<String?>? redirectUrl,

  /// State returned by GitHub in the OAuth callback. Must be the state returned by `StartIntegrationAuthorization`.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCode': authorizationCode,
      'redirectUrl': ?redirectUrl,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationCode: pulumi.decodeInput(
        map['authorizationCode'],
        pulumi.decodeString,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
