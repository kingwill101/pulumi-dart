// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_disk_encryption_key_vault_properties_response.dart';

/// The object that contains details of encryption used on the workspace.
class const ManagedDiskEncryptionResponse({
  /// The encryption keySource (provider). Possible values (case-insensitive):  Microsoft.Keyvault. Not allowed in Serverless ComputeMode workspace.
  required final pulumi.Input<String> keySource,

  /// Key Vault input properties for encryption.
  required final pulumi.Input<ManagedDiskEncryptionKeyVaultPropertiesResponse>
  keyVaultProperties,

  /// Indicate whether the latest key version should be automatically used for Managed Disk Encryption.
  final pulumi.Input<bool?>? rotationToLatestKeyVersionEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keySource': keySource,
      'keyVaultProperties':
          pulumi.Input.mapInputValue<
            ManagedDiskEncryptionKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'rotationToLatestKeyVersionEnabled': ?rotationToLatestKeyVersionEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keySource: pulumi.decodeInput(map['keySource'], pulumi.decodeString),
      keyVaultProperties: pulumi.decodeObjectInput(
        map['keyVaultProperties'],
        ManagedDiskEncryptionKeyVaultPropertiesResponse.fromMap,
      ),
      rotationToLatestKeyVersionEnabled: pulumi.decodeOptionalInput(
        map['rotationToLatestKeyVersionEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
