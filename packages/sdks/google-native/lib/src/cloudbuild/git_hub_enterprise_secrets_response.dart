// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitHubEnterpriseSecrets represents the names of all necessary secrets in Secret Manager for a GitHub Enterprise server. Format is: projects//secrets/.
class const GitHubEnterpriseSecretsResponse({
  /// The resource name for the OAuth client ID secret in Secret Manager.
  required final pulumi.Input<String> oauthClientIdName,

  /// The resource name for the OAuth client ID secret version in Secret Manager.
  required final pulumi.Input<String> oauthClientIdVersionName,

  /// The resource name for the OAuth secret in Secret Manager.
  required final pulumi.Input<String> oauthSecretName,

  /// The resource name for the OAuth secret secret version in Secret Manager.
  required final pulumi.Input<String> oauthSecretVersionName,

  /// The resource name for the private key secret.
  required final pulumi.Input<String> privateKeyName,

  /// The resource name for the private key secret version.
  required final pulumi.Input<String> privateKeyVersionName,

  /// The resource name for the webhook secret in Secret Manager.
  required final pulumi.Input<String> webhookSecretName,

  /// The resource name for the webhook secret secret version in Secret Manager.
  required final pulumi.Input<String> webhookSecretVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthClientIdName': oauthClientIdName,
      'oauthClientIdVersionName': oauthClientIdVersionName,
      'oauthSecretName': oauthSecretName,
      'oauthSecretVersionName': oauthSecretVersionName,
      'privateKeyName': privateKeyName,
      'privateKeyVersionName': privateKeyVersionName,
      'webhookSecretName': webhookSecretName,
      'webhookSecretVersionName': webhookSecretVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthClientIdName: pulumi.decodeInput(
        map['oauthClientIdName'],
        pulumi.decodeString,
      ),
      oauthClientIdVersionName: pulumi.decodeInput(
        map['oauthClientIdVersionName'],
        pulumi.decodeString,
      ),
      oauthSecretName: pulumi.decodeInput(
        map['oauthSecretName'],
        pulumi.decodeString,
      ),
      oauthSecretVersionName: pulumi.decodeInput(
        map['oauthSecretVersionName'],
        pulumi.decodeString,
      ),
      privateKeyName: pulumi.decodeInput(
        map['privateKeyName'],
        pulumi.decodeString,
      ),
      privateKeyVersionName: pulumi.decodeInput(
        map['privateKeyVersionName'],
        pulumi.decodeString,
      ),
      webhookSecretName: pulumi.decodeInput(
        map['webhookSecretName'],
        pulumi.decodeString,
      ),
      webhookSecretVersionName: pulumi.decodeInput(
        map['webhookSecretVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
