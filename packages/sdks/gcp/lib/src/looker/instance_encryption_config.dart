// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceEncryptionConfig({
  /// Name of the customer managed encryption key (CMEK) in KMS.
  final pulumi.Input<String?>? kmsKeyName,

  /// (Output)
  /// Full name and version of the CMEK key currently in use to encrypt Looker data.
  final pulumi.Input<String?>? kmsKeyNameVersion,

  /// (Output)
  /// Status of the customer managed encryption key (CMEK) in KMS.
  final pulumi.Input<String?>? kmsKeyState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': ?kmsKeyName,
      'kmsKeyNameVersion': ?kmsKeyNameVersion,
      'kmsKeyState': ?kmsKeyState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      kmsKeyNameVersion: pulumi.decodeOptionalInput(
        map['kmsKeyNameVersion'],
        pulumi.decodeString,
      ),
      kmsKeyState: pulumi.decodeOptionalInput(
        map['kmsKeyState'],
        pulumi.decodeString,
      ),
    );
  }
}
