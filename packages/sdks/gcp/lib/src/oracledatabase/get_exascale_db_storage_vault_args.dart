// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_exascale_db_storage_vault_get_exascale_db_storage_vault_args_doc}
/// Arguments for getExascaleDbStorageVault.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_exascale_db_storage_vault_get_exascale_db_storage_vault_args_doc}
class const GetExascaleDbStorageVaultArgs({
  /// The ID of the ExascaleDbStorageVault.
  required final pulumi.Input<String> exascaleDbStorageVaultId,

  /// The location of the resource.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exascaleDbStorageVaultId': exascaleDbStorageVaultId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exascaleDbStorageVaultId: pulumi.decodeInput(
        map['exascaleDbStorageVaultId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
