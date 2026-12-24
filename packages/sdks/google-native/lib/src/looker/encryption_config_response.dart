// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption configuration (i.e. CMEK).
class const EncryptionConfigResponse({
  /// Name of the CMEK key in KMS (input parameter).
  required final pulumi.Input<String> kmsKeyName,

  /// Full name and version of the CMEK key currently in use to encrypt Looker data. Format: `projects/{project}/locations/{location}/keyRings/{ring}/cryptoKeys/{key}/cryptoKeyVersions/{version}`. Empty if CMEK is not configured in this instance.
  required final pulumi.Input<String> kmsKeyNameVersion,

  /// Status of the CMEK key.
  required final pulumi.Input<String> kmsKeyState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyName': kmsKeyName,
      'kmsKeyNameVersion': kmsKeyNameVersion,
      'kmsKeyState': kmsKeyState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      kmsKeyNameVersion: pulumi.decodeInput(
        map['kmsKeyNameVersion'],
        pulumi.decodeString,
      ),
      kmsKeyState: pulumi.decodeInput(map['kmsKeyState'], pulumi.decodeString),
    );
  }
}
