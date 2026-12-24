// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BitbucketServerSecrets represents the secrets in Secret Manager for a Bitbucket Server.
class const BitbucketServerSecretsResponse({
  /// The resource name for the admin access token's secret version.
  required final pulumi.Input<String> adminAccessTokenVersionName,

  /// The resource name for the read access token's secret version.
  required final pulumi.Input<String> readAccessTokenVersionName,

  /// Immutable. The resource name for the webhook secret's secret version. Once this field has been set, it cannot be changed. If you need to change it, please create another BitbucketServerConfig.
  required final pulumi.Input<String> webhookSecretVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminAccessTokenVersionName': adminAccessTokenVersionName,
      'readAccessTokenVersionName': readAccessTokenVersionName,
      'webhookSecretVersionName': webhookSecretVersionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminAccessTokenVersionName: pulumi.decodeInput(
        map['adminAccessTokenVersionName'],
        pulumi.decodeString,
      ),
      readAccessTokenVersionName: pulumi.decodeInput(
        map['readAccessTokenVersionName'],
        pulumi.decodeString,
      ),
      webhookSecretVersionName: pulumi.decodeInput(
        map['webhookSecretVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
