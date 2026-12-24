// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key_source_type.dart';
import 'encryption_properties_identity.dart';
import 'key_vault_properties.dart';

/// The encryption settings for automation account
class const EncryptionProperties({
  /// User identity used for CMK.
  final pulumi.Input<EncryptionPropertiesIdentity?>? identity,

  /// Encryption Key Source
  final pulumi.Input<EncryptionKeySourceType?>? keySource,

  /// Key vault properties.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPropertiesIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keySource':
          ?pulumi.Input.mapOptionalInputValue<EncryptionKeySourceType, String>(
            keySource,
            (value) => value.wireValue,
          ),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionPropertiesIdentity.fromMap,
      ),
      keySource: pulumi.decodeEnumOptionalInput(
        map['keySource'],
        EncryptionKeySourceType.fromValue,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
    );
  }
}
