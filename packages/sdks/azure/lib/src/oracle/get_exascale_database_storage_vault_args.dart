// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_get_exascale_database_storage_vault_get_exascale_database_storage_vault_args_doc}
/// Arguments for getExascaleDatabaseStorageVault.
/// {@endtemplate}
/// {@macro pulumi_oracle_get_exascale_database_storage_vault_get_exascale_database_storage_vault_args_doc}
class const GetExascaleDatabaseStorageVaultArgs({
  /// The name of this Exadata Database Storage Vault.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Exadata Database Storage Vault exists.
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
