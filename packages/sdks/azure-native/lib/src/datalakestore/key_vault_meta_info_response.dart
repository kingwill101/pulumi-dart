// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata information used by account encryption.
class const KeyVaultMetaInfoResponse({
  /// The name of the user managed encryption key.
  required final pulumi.Input<String> encryptionKeyName,

  /// The version of the user managed encryption key.
  required final pulumi.Input<String> encryptionKeyVersion,

  /// The resource identifier for the user managed Key Vault being used to encrypt.
  required final pulumi.Input<String> keyVaultResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKeyName': encryptionKeyName,
      'encryptionKeyVersion': encryptionKeyVersion,
      'keyVaultResourceId': keyVaultResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKeyName: pulumi.decodeInput(
        map['encryptionKeyName'],
        pulumi.decodeString,
      ),
      encryptionKeyVersion: pulumi.decodeInput(
        map['encryptionKeyVersion'],
        pulumi.decodeString,
      ),
      keyVaultResourceId: pulumi.decodeInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
