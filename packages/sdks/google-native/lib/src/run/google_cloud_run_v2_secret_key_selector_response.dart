// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SecretEnvVarSource represents a source for the value of an EnvVar.
class const GoogleCloudRunV2SecretKeySelectorResponse({
  /// The name of the secret in Cloud Secret Manager. Format: {secret_name} if the secret is in the same project. projects/{project}/secrets/{secret_name} if the secret is in a different project.
  required final pulumi.Input<String> secret,

  /// The Cloud Secret Manager secret version. Can be 'latest' for the latest version, an integer for a specific version, or a version alias.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secret': secret, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
