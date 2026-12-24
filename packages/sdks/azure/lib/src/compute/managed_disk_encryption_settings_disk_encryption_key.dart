// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDiskEncryptionSettingsDiskEncryptionKey({
  /// The URL to the Key Vault Secret used as the Disk Encryption Key. This can be found as `id` on the `azure.keyvault.Secret` resource.
  required final pulumi.Input<String> secretUrl,

  /// The ID of the source Key Vault. This can be found as `id` on the `azure.keyvault.KeyVault` resource.
  required final pulumi.Input<String> sourceVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretUrl': secretUrl,
      'sourceVaultId': sourceVaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretUrl: pulumi.decodeInput(map['secretUrl'], pulumi.decodeString),
      sourceVaultId: pulumi.decodeInput(
        map['sourceVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
