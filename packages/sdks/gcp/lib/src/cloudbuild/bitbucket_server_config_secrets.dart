// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BitbucketServerConfigSecrets({
  /// The resource name for the admin access token's secret version.
  required final pulumi.Input<String> adminAccessTokenVersionName,

  /// The resource name for the read access token's secret version.
  required final pulumi.Input<String> readAccessTokenVersionName,

  /// Immutable. The resource name for the webhook secret's secret version. Once this field has been set, it cannot be changed.
  /// Changing this field will result in deleting/ recreating the resource.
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
