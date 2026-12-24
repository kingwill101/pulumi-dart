// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'source_vault_response.dart';

/// Key Vault Key Url to be used for server side encryption of Managed Disks and Snapshots
class const KeyForDiskEncryptionSetResponse({
  /// Fully versioned Key Url pointing to a key in KeyVault. Version segment of the Url is required regardless of rotationToLatestKeyVersionEnabled value.
  required final pulumi.Input<String> keyUrl,

  /// Resource id of the KeyVault containing the key or secret. This property is optional and cannot be used if the KeyVault subscription is not the same as the Disk Encryption Set subscription.
  final pulumi.Input<SourceVaultResponse?>? sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyUrl': keyUrl,
      'sourceVault':
          ?pulumi.Input.mapOptionalInputValue<
            SourceVaultResponse,
            Map<String, dynamic>
          >(sourceVault, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeOptionalObjectInput(
        map['sourceVault'],
        SourceVaultResponse.fromMap,
      ),
    );
  }
}
