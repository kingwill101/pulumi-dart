// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitLabSecrets represents the secrets in Secret Manager for a GitLab integration.
class const GitLabSecretsResponse({
  /// The resource name for the api access token’s secret version
  required final pulumi.Input<String> apiAccessTokenVersion,

  /// Immutable. API Key that will be attached to webhook requests from GitLab to Cloud Build.
  required final pulumi.Input<String> apiKeyVersion,

  /// The resource name for the read access token’s secret version
  required final pulumi.Input<String> readAccessTokenVersion,

  /// Immutable. The resource name for the webhook secret’s secret version. Once this field has been set, it cannot be changed. If you need to change it, please create another GitLabConfig.
  required final pulumi.Input<String> webhookSecretVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiAccessTokenVersion': apiAccessTokenVersion,
      'apiKeyVersion': apiKeyVersion,
      'readAccessTokenVersion': readAccessTokenVersion,
      'webhookSecretVersion': webhookSecretVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiAccessTokenVersion: pulumi.decodeInput(
        map['apiAccessTokenVersion'],
        pulumi.decodeString,
      ),
      apiKeyVersion: pulumi.decodeInput(
        map['apiKeyVersion'],
        pulumi.decodeString,
      ),
      readAccessTokenVersion: pulumi.decodeInput(
        map['readAccessTokenVersion'],
        pulumi.decodeString,
      ),
      webhookSecretVersion: pulumi.decodeInput(
        map['webhookSecretVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
