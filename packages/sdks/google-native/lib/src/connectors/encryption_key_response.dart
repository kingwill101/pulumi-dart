// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption Key value.
class const EncryptionKeyResponse({
  /// The [KMS key name] with which the content of the Operation is encrypted. The expected format: `projects/*/locations/*/keyRings/*/cryptoKeys/*`. Will be empty string if google managed.
  required final pulumi.Input<String> kmsKeyName,

  /// Type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyName': kmsKeyName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
