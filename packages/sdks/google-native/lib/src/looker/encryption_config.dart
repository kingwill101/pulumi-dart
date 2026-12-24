// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption configuration (i.e. CMEK).
class const EncryptionConfig({
  /// Name of the CMEK key in KMS (input parameter).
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
