// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodePoolLocalDiskEncryption({
  /// The Cloud KMS CryptoKey e.g. projects/{project}/locations/{location}/keyRings/{keyRing}/cryptoKeys/{cryptoKey} to use for protecting node local disks.
  /// If not specified, a Google-managed key will be used instead.
  final pulumi.Input<String?>? kmsKey,

  /// (Output)
  /// The Cloud KMS CryptoKeyVersion currently in use for protecting node local disks. Only applicable if kmsKey is set.
  final pulumi.Input<String?>? kmsKeyActiveVersion,

  /// (Output)
  /// Availability of the Cloud KMS CryptoKey. If not KEY_AVAILABLE, then nodes may go offline as they cannot access their local data.
  /// This can be caused by a lack of permissions to use the key, or if the key is disabled or deleted.
  final pulumi.Input<String?>? kmsKeyState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKey': ?kmsKey,
      'kmsKeyActiveVersion': ?kmsKeyActiveVersion,
      'kmsKeyState': ?kmsKeyState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKey: pulumi.decodeOptionalInput(map['kmsKey'], pulumi.decodeString),
      kmsKeyActiveVersion: pulumi.decodeOptionalInput(
        map['kmsKeyActiveVersion'],
        pulumi.decodeString,
      ),
      kmsKeyState: pulumi.decodeOptionalInput(
        map['kmsKeyState'],
        pulumi.decodeString,
      ),
    );
  }
}
