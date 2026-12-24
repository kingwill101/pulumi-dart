// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties_response.dart';

/// Encryption key containing details about key to encrypt different keys.
class KeyEncryptionKeyResponse {
  /// Managed identity properties used for key encryption.
  final pulumi.Input<IdentityPropertiesResponse?>? identityProperties;

  /// Type of encryption key used for key encryption.
  final pulumi.Input<String> kekType;

  /// Key encryption key. It is required in case of Customer managed KekType.
  final pulumi.Input<String?>? kekUrl;

  /// Kek vault resource id. It is required in case of Customer managed KekType.
  final pulumi.Input<String?>? kekVaultResourceID;

  /// Creates a new [KeyEncryptionKeyResponse].
  /// [identityProperties] Managed identity properties used for key encryption.
  /// [kekType] Type of encryption key used for key encryption.
  /// [kekUrl] Key encryption key. It is required in case of Customer managed KekType.
  /// [kekVaultResourceID] Kek vault resource id. It is required in case of Customer managed KekType.
  new({
    this.identityProperties,
    pulumi.Input<String>? kekType,
    this.kekUrl,
    this.kekVaultResourceID,
  }) : kekType = kekType ?? pulumi.Input.fromValue('MicrosoftManaged');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityPropertiesResponse,
            Map<String, dynamic>
          >(identityProperties, (value) => value.toMap()),
      'kekType': kekType,
      'kekUrl': ?kekUrl,
      'kekVaultResourceID': ?kekVaultResourceID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityProperties: pulumi.decodeOptionalObjectInput(
        map['identityProperties'],
        IdentityPropertiesResponse.fromMap,
      ),
      kekType: pulumi.decodeInput(map['kekType'], pulumi.decodeString),
      kekUrl: pulumi.decodeOptionalInput(map['kekUrl'], pulumi.decodeString),
      kekVaultResourceID: pulumi.decodeOptionalInput(
        map['kekVaultResourceID'],
        pulumi.decodeString,
      ),
    );
  }
}
