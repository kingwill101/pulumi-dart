// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterKeyManagementService({
  /// Identifier of Azure Key Vault key. See [key identifier format](https://learn.microsoft.com/en-us/azure/key-vault/general/about-keys-secrets-certificates#vault-name-and-object-name) for more details.
  required final pulumi.Input<String> keyVaultKeyId,

  /// Network access of the key vault Network access of key vault. The possible values are `Public` and `Private`. `Public` means the key vault allows public access from all networks. `Private` means the key vault disables public access and enables private link. Defaults to `Public`.
  final pulumi.Input<String?>? keyVaultNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': keyVaultKeyId,
      'keyVaultNetworkAccess': ?keyVaultNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      keyVaultNetworkAccess: pulumi.decodeOptionalInput(
        map['keyVaultNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
