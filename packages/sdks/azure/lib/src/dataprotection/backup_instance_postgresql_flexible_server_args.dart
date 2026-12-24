// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_backup_instance_postgresql_flexible_server_backup_instance_postgresql_flexible_server_args_doc}
/// The set of arguments for BackupInstancePostgresqlFlexibleServer.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_instance_postgresql_flexible_server_backup_instance_postgresql_flexible_server_args_doc}
class const BackupInstancePostgresqlFlexibleServerArgs({
  /// The ID of the Backup Policy.
  required final pulumi.Input<String> backupPolicyId,

  /// The location of the source database. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Backup Instance for the PostgreSQL Flexible Server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the source server. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serverId,

  /// The ID of the Backup Vault within which the PostgreSQL Flexible Server Backup Instance should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': backupPolicyId,
      'location': ?location,
      'name': ?name,
      'serverId': serverId,
      'vaultId': vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
      vaultId: pulumi.decodeInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
