// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the encryption key properties
class EncryptionKeyDetails {
  /// The type of kek encryption key
  final pulumi.Input<dynamic>? kekType;

  /// Specifies the url for kek encryption key.
  final pulumi.Input<String?>? kekUrl;

  /// Specifies the keyvault resource id for kek encryption key.
  final pulumi.Input<String?>? kekVaultResourceID;

  /// Creates a new [EncryptionKeyDetails].
  /// [kekType] The type of kek encryption key
  /// [kekUrl] Specifies the url for kek encryption key.
  /// [kekVaultResourceID] Specifies the keyvault resource id for kek encryption key.
  new({pulumi.Input<dynamic>? kekType, this.kekUrl, this.kekVaultResourceID})
    : kekType = kekType ?? pulumi.Input.fromValue('MicrosoftManaged');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kekType': ?kekType,
      'kekUrl': ?kekUrl,
      'kekVaultResourceID': ?kekVaultResourceID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kekType: pulumi.decodeOptionalInput(map['kekType'], (value) => value),
      kekUrl: pulumi.decodeOptionalInput(map['kekUrl'], pulumi.decodeString),
      kekVaultResourceID: pulumi.decodeOptionalInput(
        map['kekVaultResourceID'],
        pulumi.decodeString,
      ),
    );
  }
}
