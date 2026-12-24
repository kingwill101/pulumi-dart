// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The key vault properties for the encryption scope. This is a required field if encryption scope 'source' attribute is set to 'Microsoft.KeyVault'.
class const EncryptionScopeKeyVaultProperties({
  /// The object identifier for a key vault key object. When applied, the encryption scope will use the key referenced by the identifier to enable customer-managed key support on this encryption scope.
  final pulumi.Input<String?>? keyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyUri': ?keyUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUri: pulumi.decodeOptionalInput(map['keyUri'], pulumi.decodeString),
    );
  }
}
