// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The key vault properties for the encryption scope. This is a required field if encryption scope 'source' attribute is set to 'Microsoft.KeyVault'.
class const EncryptionScopeKeyVaultPropertiesResponse({
  /// The object identifier of the current versioned Key Vault Key in use.
  required final pulumi.Input<String> currentVersionedKeyIdentifier,

  /// The object identifier for a key vault key object. When applied, the encryption scope will use the key referenced by the identifier to enable customer-managed key support on this encryption scope.
  final pulumi.Input<String?>? keyUri,

  /// Timestamp of last rotation of the Key Vault Key.
  required final pulumi.Input<String> lastKeyRotationTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersionedKeyIdentifier': currentVersionedKeyIdentifier,
      'keyUri': ?keyUri,
      'lastKeyRotationTimestamp': lastKeyRotationTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersionedKeyIdentifier: pulumi.decodeInput(
        map['currentVersionedKeyIdentifier'],
        pulumi.decodeString,
      ),
      keyUri: pulumi.decodeOptionalInput(map['keyUri'], pulumi.decodeString),
      lastKeyRotationTimestamp: pulumi.decodeInput(
        map['lastKeyRotationTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
