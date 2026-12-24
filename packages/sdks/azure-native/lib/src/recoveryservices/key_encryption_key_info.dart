// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key Encryption Key (KEK) information.
class const KeyEncryptionKeyInfo({
  /// The key URL / identifier.
  final pulumi.Input<String?>? keyIdentifier,

  /// The KeyVault resource ARM Id for key.
  final pulumi.Input<String?>? keyVaultResourceArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyIdentifier': ?keyIdentifier,
      'keyVaultResourceArmId': ?keyVaultResourceArmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyIdentifier: pulumi.decodeOptionalInput(
        map['keyIdentifier'],
        pulumi.decodeString,
      ),
      keyVaultResourceArmId: pulumi.decodeOptionalInput(
        map['keyVaultResourceArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
