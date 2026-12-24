// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GitHubEnterpriseSecrets represents the names of all necessary secrets in Secret Manager for a GitHub Enterprise server. Format is: projects//secrets/.
class const GitHubEnterpriseSecrets({
  /// The resource name for the OAuth client ID secret in Secret Manager.
  final pulumi.Input<String?>? oauthClientIdName,

  /// The resource name for the OAuth client ID secret version in Secret Manager.
  final pulumi.Input<String?>? oauthClientIdVersionName,

  /// The resource name for the OAuth secret in Secret Manager.
  final pulumi.Input<String?>? oauthSecretName,

  /// The resource name for the OAuth secret secret version in Secret Manager.
  final pulumi.Input<String?>? oauthSecretVersionName,

  /// The resource name for the private key secret.
  final pulumi.Input<String?>? privateKeyName,

  /// The resource name for the private key secret version.
  final pulumi.Input<String?>? privateKeyVersionName,

  /// The resource name for the webhook secret in Secret Manager.
  final pulumi.Input<String?>? webhookSecretName,

  /// The resource name for the webhook secret secret version in Secret Manager.
  final pulumi.Input<String?>? webhookSecretVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oauthClientIdName': ?oauthClientIdName,
      'oauthClientIdVersionName': ?oauthClientIdVersionName,
      'oauthSecretName': ?oauthSecretName,
      'oauthSecretVersionName': ?oauthSecretVersionName,
      'privateKeyName': ?privateKeyName,
      'privateKeyVersionName': ?privateKeyVersionName,
      'webhookSecretName': ?webhookSecretName,
      'webhookSecretVersionName': ?webhookSecretVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthClientIdName: pulumi.decodeOptionalInput(
        map['oauthClientIdName'],
        pulumi.decodeString,
      ),
      oauthClientIdVersionName: pulumi.decodeOptionalInput(
        map['oauthClientIdVersionName'],
        pulumi.decodeString,
      ),
      oauthSecretName: pulumi.decodeOptionalInput(
        map['oauthSecretName'],
        pulumi.decodeString,
      ),
      oauthSecretVersionName: pulumi.decodeOptionalInput(
        map['oauthSecretVersionName'],
        pulumi.decodeString,
      ),
      privateKeyName: pulumi.decodeOptionalInput(
        map['privateKeyName'],
        pulumi.decodeString,
      ),
      privateKeyVersionName: pulumi.decodeOptionalInput(
        map['privateKeyVersionName'],
        pulumi.decodeString,
      ),
      webhookSecretName: pulumi.decodeOptionalInput(
        map['webhookSecretName'],
        pulumi.decodeString,
      ),
      webhookSecretVersionName: pulumi.decodeOptionalInput(
        map['webhookSecretVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
