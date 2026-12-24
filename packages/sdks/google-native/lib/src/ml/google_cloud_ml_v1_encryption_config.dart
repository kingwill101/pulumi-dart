// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a custom encryption key configuration that can be applied to a resource.
class const GoogleCloudMlV1EncryptionConfig({
  /// The Cloud KMS resource identifier of the customer-managed encryption key used to protect a resource, such as a training job. It has the following format: `projects/{PROJECT_ID}/locations/{REGION}/keyRings/{KEY_RING_NAME}/cryptoKeys/{KEY_NAME}`
  final pulumi.Input<String?>? kmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyName': ?kmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
