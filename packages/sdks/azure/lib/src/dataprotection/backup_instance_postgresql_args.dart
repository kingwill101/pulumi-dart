// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_backup_instance_postgresql_backup_instance_postgresql_args_doc}
/// The set of arguments for BackupInstancePostgresql.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_instance_postgresql_backup_instance_postgresql_args_doc}
class const BackupInstancePostgresqlArgs({
  /// The ID of the Backup Policy.
  required final pulumi.Input<String> backupPolicyId,

  /// The ID or versionless ID of the key vault secret which stores the connection string of the database.
  final pulumi.Input<String?>? databaseCredentialKeyVaultSecretId,

  /// The ID of the source database. Changing this forces a new Backup Instance PostgreSQL to be created.
  required final pulumi.Input<String> databaseId,

  /// The location of the source database. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance PostgreSQL. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Backup Vault within which the PostgreSQL Backup Instance should exist. Changing this forces a new Backup Instance PostgreSQL to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'databaseCredentialKeyVaultSecretId': ?databaseCredentialKeyVaultSecretId,
      'databaseId': databaseId,
      'location': ?location,
      'name': ?name,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      databaseCredentialKeyVaultSecretId: pulumi.decodeOptionalInput(
        map['databaseCredentialKeyVaultSecretId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
