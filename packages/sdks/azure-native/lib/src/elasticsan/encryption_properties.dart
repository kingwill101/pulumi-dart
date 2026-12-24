// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_identity.dart';
import 'key_vault_properties.dart';

/// The encryption settings on the volume group.
class const EncryptionProperties({
  /// The identity to be used with service-side encryption at rest.
  final pulumi.Input<EncryptionIdentity?>? encryptionIdentity,

  /// Properties provided by key vault.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionIdentity,
            Map<String, dynamic>
          >(encryptionIdentity, (value) => value.toMap()),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionIdentity: pulumi.decodeOptionalObjectInput(
        map['encryptionIdentity'],
        EncryptionIdentity.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
    );
  }
}
