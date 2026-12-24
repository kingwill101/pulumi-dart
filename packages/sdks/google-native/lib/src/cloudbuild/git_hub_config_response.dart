// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oauth_credential_response.dart';

/// Configuration for connections to github.com.
class const GitHubConfigResponse({
  /// GitHub App installation id.
  required final pulumi.Input<String> appInstallationId,

  /// OAuth credential of the account that authorized the Cloud Build GitHub App. It is recommended to use a robot account instead of a human user account. The OAuth token must be tied to the Cloud Build GitHub App.
  required final pulumi.Input<OAuthCredentialResponse> authorizerCredential,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appInstallationId': appInstallationId,
      'authorizerCredential':
          pulumi.Input.mapInputValue<
            OAuthCredentialResponse,
            Map<String, dynamic>
          >(authorizerCredential, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appInstallationId: pulumi.decodeInput(
        map['appInstallationId'],
        pulumi.decodeString,
      ),
      authorizerCredential: pulumi.decodeObjectInput(
        map['authorizerCredential'],
        OAuthCredentialResponse.fromMap,
      ),
    );
  }
}
