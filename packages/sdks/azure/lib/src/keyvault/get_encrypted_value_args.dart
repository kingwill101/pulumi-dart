// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_encrypted_value_get_encrypted_value_args_doc}
/// Arguments for getEncryptedValue.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_encrypted_value_get_encrypted_value_args_doc}
class const GetEncryptedValueArgs({
  /// The Algorithm which should be used to Decrypt/Encrypt this Value. Possible values are `RSA1_5`, `RSA-OAEP` and `RSA-OAEP-256`.
  required final pulumi.Input<String> algorithm,

  /// The Base64 URL Encoded Encrypted Data which should be decrypted into `plainTextValue`.
  final pulumi.Input<String?>? encryptedData,

  /// The ID of the Key Vault Key which should be used to Decrypt/Encrypt this Value.
  required final pulumi.Input<String> keyVaultKeyId,

  /// The plain-text value which should be Encrypted into `encryptedData`.
  ///
  /// &gt; **Note:** One of either `encryptedData` or `plainTextValue` must be specified and is used to populate the encrypted/decrypted value for the other field.
  final pulumi.Input<String?>? plainTextValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'encryptedData': ?encryptedData,
      'keyVaultKeyId': keyVaultKeyId,
      'plainTextValue': ?plainTextValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      encryptedData: pulumi.decodeOptionalInput(
        map['encryptedData'],
        pulumi.decodeString,
      ),
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      plainTextValue: pulumi.decodeOptionalInput(
        map['plainTextValue'],
        pulumi.decodeString,
      ),
    );
  }
}
