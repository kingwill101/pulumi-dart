// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IntegrationProviderConfigurationGithubAuthorization {
  /// Single-use OAuth authorization code returned by GitHub.
  final pulumi.Input<String> authorizationCode;
  /// Redirect URL used to obtain the authorization code. Must start with `https://`. Defaults to the GitHub App's default redirect URL.
  final pulumi.Input<String?>? redirectUrl;
  /// State returned by GitHub in the OAuth callback. Must be the state returned by `StartIntegrationAuthorization`.
  final pulumi.Input<String> state;

  /// Creates a new [IntegrationProviderConfigurationGithubAuthorization].
  /// [authorizationCode] Single-use OAuth authorization code returned by GitHub.
  /// [redirectUrl] Redirect URL used to obtain the authorization code. Must start with `https://`. Defaults to the GitHub App's default redirect URL.
  /// [state] State returned by GitHub in the OAuth callback. Must be the state returned by `StartIntegrationAuthorization`.
  const IntegrationProviderConfigurationGithubAuthorization({
    required this.authorizationCode,
    this.redirectUrl,
    required this.state,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationCode': authorizationCode,
      'redirectUrl': ?redirectUrl,
      'state': state,
    };
  }

  factory IntegrationProviderConfigurationGithubAuthorization.fromMap(Map<String, dynamic> map) {
    return IntegrationProviderConfigurationGithubAuthorization(
      authorizationCode: pulumi.Input.fromValue(map['authorizationCode'] as String),
      redirectUrl: (() { final guardedValue = map['redirectUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      state: pulumi.Input.fromValue(map['state'] as String),
    );
  }
}
