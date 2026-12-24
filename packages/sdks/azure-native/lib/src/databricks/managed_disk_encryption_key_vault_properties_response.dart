// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key Vault input properties for encryption.
class const ManagedDiskEncryptionKeyVaultPropertiesResponse({
  /// The name of KeyVault key.
  required final pulumi.Input<String> keyName,

  /// The URI of KeyVault.
  required final pulumi.Input<String> keyVaultUri,

  /// The version of KeyVault key.
  required final pulumi.Input<String> keyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': keyName,
      'keyVaultUri': keyVaultUri,
      'keyVersion': keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVaultUri: pulumi.decodeInput(map['keyVaultUri'], pulumi.decodeString),
      keyVersion: pulumi.decodeInput(map['keyVersion'], pulumi.decodeString),
    );
  }
}
