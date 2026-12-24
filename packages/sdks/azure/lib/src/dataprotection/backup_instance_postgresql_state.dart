// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupInstancePostgresql resources.
class const BackupInstancePostgresqlState({
  /// The ID of the Backup Policy.
  final pulumi.Input<String?>? backupPolicyId,

  /// The ID or versionless ID of the key vault secret which stores the connection string of the database.
  final pulumi.Input<String?>? databaseCredentialKeyVaultSecretId,

  /// The ID of the source database. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? databaseId,

  /// The location of the source database. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance PostgreSQL. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? name,

  /// The protection state of the Backup Instance PostgreSQL.
  final pulumi.Input<String?>? protectionState,

  /// The ID of the Backup Vault within which the PostgreSQL Backup Instance should exist. Changing this forces a new Backup Instance PostgreSQL to be created.
  final pulumi.Input<String?>? vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'databaseCredentialKeyVaultSecretId': ?databaseCredentialKeyVaultSecretId,
      'databaseId': ?databaseId,
      'location': ?location,
      'name': ?name,
      'protectionState': ?protectionState,
      'vaultId': ?vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      databaseCredentialKeyVaultSecretId: pulumi.decodeOptionalInput(
        map['databaseCredentialKeyVaultSecretId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeOptionalInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
