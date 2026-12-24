// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEncryptedValue.
class const GetEncryptedValueResult({
  final String? algorithm,

  /// The Base64URL decoded string of `plainTextValue`. Because the API would remove padding characters of `plainTextValue` when encrypting, this attribute is useful to get the original value.
  final String? decodedPlainTextValue,
  final String? encryptedData,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultKeyId,
  final String? plainTextValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': ?algorithm,
      'decodedPlainTextValue': ?decodedPlainTextValue,
      'encryptedData': ?encryptedData,
      'id': ?id,
      'keyVaultKeyId': ?keyVaultKeyId,
      'plainTextValue': ?plainTextValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeOptional(map['algorithm'], pulumi.decodeString),
      decodedPlainTextValue: pulumi.decodeOptional(
        map['decodedPlainTextValue'],
        pulumi.decodeString,
      ),
      encryptedData: pulumi.decodeOptional(
        map['encryptedData'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultKeyId: pulumi.decodeOptional(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      plainTextValue: pulumi.decodeOptional(
        map['plainTextValue'],
        pulumi.decodeString,
      ),
    );
  }
}
