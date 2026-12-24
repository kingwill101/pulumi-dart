// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Disk Encryption Key Information (BitLocker Encryption Key (BEK) on Windows).
class const DiskEncryptionKeyInfo({
  /// The KeyVault resource ARM id for secret.
  final pulumi.Input<String?>? keyVaultResourceArmId,

  /// The secret url / identifier.
  final pulumi.Input<String?>? secretIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultResourceArmId': ?keyVaultResourceArmId,
      'secretIdentifier': ?secretIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultResourceArmId: pulumi.decodeOptionalInput(
        map['keyVaultResourceArmId'],
        pulumi.decodeString,
      ),
      secretIdentifier: pulumi.decodeOptionalInput(
        map['secretIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
