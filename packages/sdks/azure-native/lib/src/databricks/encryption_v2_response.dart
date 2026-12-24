// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_v2_key_vault_properties_response.dart';

/// The object that contains details of encryption used on the workspace.
class const EncryptionV2Response({
  /// The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.Keyvault
  required final pulumi.Input<String> keySource,

  /// Key Vault input properties for encryption.
  final pulumi.Input<EncryptionV2KeyVaultPropertiesResponse?>?
  keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySource': keySource,
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionV2KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySource: pulumi.decodeInput(map['keySource'], pulumi.decodeString),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        EncryptionV2KeyVaultPropertiesResponse.fromMap,
      ),
    );
  }
}
