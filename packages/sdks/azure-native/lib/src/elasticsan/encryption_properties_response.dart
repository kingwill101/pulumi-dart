// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_identity_response.dart';
import 'key_vault_properties_response.dart';

/// The encryption settings on the volume group.
class const EncryptionPropertiesResponse({
  /// The identity to be used with service-side encryption at rest.
  final pulumi.Input<EncryptionIdentityResponse?>? encryptionIdentity,

  /// Properties provided by key vault.
  final pulumi.Input<KeyVaultPropertiesResponse?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionIdentityResponse,
            Map<String, dynamic>
          >(encryptionIdentity, (value) => value.toMap()),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionIdentity: pulumi.decodeOptionalObjectInput(
        map['encryptionIdentity'],
        EncryptionIdentityResponse.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
    );
  }
}
