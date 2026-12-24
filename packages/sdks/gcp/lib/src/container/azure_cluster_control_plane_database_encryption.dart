// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterControlPlaneDatabaseEncryption({
  /// The ARM ID of the Azure Key Vault key to encrypt / decrypt data. For example: `/subscriptions/&lt;subscription-id&gt;/resourceGroups/&lt;resource-group-id&gt;/providers/Microsoft.KeyVault/vaults/&lt;key-vault-id&gt;/keys/&lt;key-name&gt;` Encryption will always take the latest version of the key and hence specific version is not supported.
  required final pulumi.Input<String> keyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyId': keyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(keyId: pulumi.decodeInput(map['keyId'], pulumi.decodeString));
  }
}
