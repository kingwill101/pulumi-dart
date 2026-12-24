// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_properties.dart';

/// Encryption key containing details about key to encrypt different keys.
class KeyEncryptionKey {
  /// Managed identity properties used for key encryption.
  final pulumi.Input<IdentityProperties?>? identityProperties;

  /// Type of encryption key used for key encryption.
  final pulumi.Input<dynamic> kekType;

  /// Key encryption key. It is required in case of Customer managed KekType.
  final pulumi.Input<String?>? kekUrl;

  /// Kek vault resource id. It is required in case of Customer managed KekType.
  final pulumi.Input<String?>? kekVaultResourceID;

  /// Creates a new [KeyEncryptionKey].
  /// [identityProperties] Managed identity properties used for key encryption.
  /// [kekType] Type of encryption key used for key encryption.
  /// [kekUrl] Key encryption key. It is required in case of Customer managed KekType.
  /// [kekVaultResourceID] Kek vault resource id. It is required in case of Customer managed KekType.
  new({
    this.identityProperties,
    pulumi.Input<dynamic>? kekType,
    this.kekUrl,
    this.kekVaultResourceID,
  }) : kekType = kekType ?? pulumi.Input.fromValue('MicrosoftManaged');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            IdentityProperties,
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
        IdentityProperties.fromMap,
      ),
      kekType: pulumi.decodeInput(map['kekType'], (value) => value),
      kekUrl: pulumi.decodeOptionalInput(map['kekUrl'], pulumi.decodeString),
      kekVaultResourceID: pulumi.decodeOptionalInput(
        map['kekVaultResourceID'],
        pulumi.decodeString,
      ),
    );
  }
}
