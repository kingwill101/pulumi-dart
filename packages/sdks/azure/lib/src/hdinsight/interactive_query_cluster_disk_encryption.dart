// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InteractiveQueryClusterDiskEncryption({
  /// This is an algorithm identifier for encryption. Possible values are `RSA1_5`, `RSA-OAEP`, `RSA-OAEP-256`.
  final pulumi.Input<String?>? encryptionAlgorithm,

  /// This is indicator to show whether resource disk encryption is enabled.
  final pulumi.Input<bool?>? encryptionAtHostEnabled,

  /// The ID of the key vault key.
  final pulumi.Input<String?>? keyVaultKeyId,

  /// This is the resource ID of Managed Identity used to access the key vault.
  final pulumi.Input<String?>? keyVaultManagedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'encryptionAtHostEnabled': ?encryptionAtHostEnabled,
      'keyVaultKeyId': ?keyVaultKeyId,
      'keyVaultManagedIdentityId': ?keyVaultManagedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      encryptionAtHostEnabled: pulumi.decodeOptionalInput(
        map['encryptionAtHostEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyId: pulumi.decodeOptionalInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      keyVaultManagedIdentityId: pulumi.decodeOptionalInput(
        map['keyVaultManagedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
