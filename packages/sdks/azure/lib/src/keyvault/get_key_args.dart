// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_key_get_key_args_doc}
/// Arguments for getKey.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_key_get_key_args_doc}
class const GetKeyArgs({
  /// Specifies the ID of the Key Vault instance where the Secret resides, available on the `azure.keyvault.KeyVault` Data Source / Resource.
  ///
  /// &gt; **Note:** The vault must be in the same subscription as the provider. If the vault is in another subscription, you must create an aliased provider for that subscription.
  required final pulumi.Input<String> keyVaultId,

  /// Specifies the name of the Key Vault Key.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyVaultId': keyVaultId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
