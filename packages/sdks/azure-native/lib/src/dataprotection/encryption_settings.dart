// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmk_kek_identity.dart';
import 'cmk_key_vault_properties.dart';

/// Customer Managed Key details of the resource.
class const EncryptionSettings({
  /// Enabling/Disabling the Double Encryption state
  final pulumi.Input<dynamic>? infrastructureEncryption,

  /// The details of the managed identity used for CMK
  final pulumi.Input<CmkKekIdentity?>? kekIdentity,

  /// The properties of the Key Vault which hosts CMK
  final pulumi.Input<CmkKeyVaultProperties?>? keyVaultProperties,

  /// Encryption state of the Backup Vault.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureEncryption': ?infrastructureEncryption,
      'kekIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            CmkKekIdentity,
            Map<String, dynamic>
          >(kekIdentity, (value) => value.toMap()),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CmkKeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureEncryption: pulumi.decodeOptionalInput(
        map['infrastructureEncryption'],
        (value) => value,
      ),
      kekIdentity: pulumi.decodeOptionalObjectInput(
        map['kekIdentity'],
        CmkKekIdentity.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        CmkKeyVaultProperties.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
