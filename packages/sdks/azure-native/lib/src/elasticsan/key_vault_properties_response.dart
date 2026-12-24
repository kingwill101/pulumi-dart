// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of key vault.
class const KeyVaultPropertiesResponse({
  /// This is a read only property that represents the expiration time of the current version of the customer managed key used for encryption.
  required final pulumi.Input<String> currentVersionedKeyExpirationTimestamp,

  /// The object identifier of the current versioned Key Vault Key in use.
  required final pulumi.Input<String> currentVersionedKeyIdentifier,

  /// The name of KeyVault key.
  final pulumi.Input<String?>? keyName,

  /// The Uri of KeyVault.
  final pulumi.Input<String?>? keyVaultUri,

  /// The version of KeyVault key.
  final pulumi.Input<String?>? keyVersion,

  /// Timestamp of last rotation of the Key Vault Key.
  required final pulumi.Input<String> lastKeyRotationTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersionedKeyExpirationTimestamp':
          currentVersionedKeyExpirationTimestamp,
      'currentVersionedKeyIdentifier': currentVersionedKeyIdentifier,
      'keyName': ?keyName,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
      'lastKeyRotationTimestamp': lastKeyRotationTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersionedKeyExpirationTimestamp: pulumi.decodeInput(
        map['currentVersionedKeyExpirationTimestamp'],
        pulumi.decodeString,
      ),
      currentVersionedKeyIdentifier: pulumi.decodeInput(
        map['currentVersionedKeyIdentifier'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      lastKeyRotationTimestamp: pulumi.decodeInput(
        map['lastKeyRotationTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
