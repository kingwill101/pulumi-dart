// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_properties_identity_response.dart';
import 'key_vault_properties_response.dart';

/// The encryption settings for automation account
class const EncryptionPropertiesResponse({
  /// User identity used for CMK.
  final pulumi.Input<EncryptionPropertiesIdentityResponse?>? identity,

  /// Encryption Key Source
  final pulumi.Input<String?>? keySource,

  /// Key vault properties.
  final pulumi.Input<KeyVaultPropertiesResponse?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionPropertiesIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keySource': ?keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionPropertiesIdentityResponse.fromMap,
      ),
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
    );
  }
}
