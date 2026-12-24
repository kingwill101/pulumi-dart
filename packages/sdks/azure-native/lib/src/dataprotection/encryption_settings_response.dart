// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmk_kek_identity_response.dart';
import 'cmk_key_vault_properties_response.dart';

/// Customer Managed Key details of the resource.
class const EncryptionSettingsResponse({
  /// Enabling/Disabling the Double Encryption state
  final pulumi.Input<String?>? infrastructureEncryption,

  /// The details of the managed identity used for CMK
  final pulumi.Input<CmkKekIdentityResponse?>? kekIdentity,

  /// The properties of the Key Vault which hosts CMK
  final pulumi.Input<CmkKeyVaultPropertiesResponse?>? keyVaultProperties,

  /// Encryption state of the Backup Vault.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureEncryption': ?infrastructureEncryption,
      'kekIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            CmkKekIdentityResponse,
            Map<String, dynamic>
          >(kekIdentity, (value) => value.toMap()),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CmkKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureEncryption: pulumi.decodeOptionalInput(
        map['infrastructureEncryption'],
        pulumi.decodeString,
      ),
      kekIdentity: pulumi.decodeOptionalObjectInput(
        map['kekIdentity'],
        CmkKekIdentityResponse.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        CmkKeyVaultPropertiesResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
