// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_key_vault_get_key_vault_args_doc}
/// Arguments for getKeyVault.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_key_vault_get_key_vault_args_doc}
class const GetKeyVaultArgs({
  /// Specifies the name of the Key Vault.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Key Vault exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
