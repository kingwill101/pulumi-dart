// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDiskEncryptionSettingsKeyEncryptionKey({
  /// The URL to the Key Vault Key used as the Key Encryption Key. This can be found as `id` on the `azure.keyvault.Key` resource.
  required final pulumi.Input<String> keyUrl,

  /// The ID of the source Key Vault. This can be found as `id` on the `azure.keyvault.KeyVault` resource.
  required final pulumi.Input<String> sourceVaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyUrl': keyUrl, 'sourceVaultId': sourceVaultId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVaultId: pulumi.decodeInput(
        map['sourceVaultId'],
        pulumi.decodeString,
      ),
    );
  }
}
