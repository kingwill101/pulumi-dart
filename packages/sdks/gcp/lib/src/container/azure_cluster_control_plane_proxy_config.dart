// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterControlPlaneProxyConfig({
  /// The ARM ID the of the resource group containing proxy keyvault. Resource group ids are formatted as `/subscriptions/&lt;subscription-id&gt;/resourceGroups/&lt;resource-group-name&gt;`
  required final pulumi.Input<String> resourceGroupId,

  /// The URL the of the proxy setting secret with its version. Secret ids are formatted as `https:&lt;key-vault-name&gt;.vault.azure.net/secrets/&lt;secret-name&gt;/&lt;secret-version&gt;`.
  required final pulumi.Input<String> secretId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupId': resourceGroupId,
      'secretId': secretId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
    );
  }
}
