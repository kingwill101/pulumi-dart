// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a custom encryption key configuration that can be applied to a resource. This will encrypt all disks in Virtual Machine.
class const EncryptionConfig({
  /// The Cloud KMS resource identifier of the customer-managed encryption key used to protect a resource, such as a disks. It has the following format: `projects/{PROJECT_ID}/locations/{REGION}/keyRings/{KEY_RING_NAME}/cryptoKeys/{KEY_NAME}`
  final pulumi.Input<String?>? kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKey': ?kmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
    );
  }
}
