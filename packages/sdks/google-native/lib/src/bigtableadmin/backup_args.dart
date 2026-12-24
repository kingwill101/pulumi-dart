// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bigtableadmin_v2_backup_args_doc}
/// The set of arguments for Backup.
/// {@endtemplate}
/// {@macro pulumi_bigtableadmin_v2_backup_args_doc}
class const BackupArgs({
  /// Required. The id of the backup to be created. The `backup_id` along with the parent `parent` are combined as {parent}/backups/{backup_id} to create the full backup name, of the form: `projects/{project}/instances/{instance}/clusters/{cluster}/backups/{backup_id}`. This string must be between 1 and 50 characters in length and match the regex _a-zA-Z0-9*.
  required final pulumi.Input<String> backupId,
  required final pulumi.Input<String> clusterId,

  /// The expiration time of the backup, with microseconds granularity that must be at least 6 hours and at most 90 days from the time the request is received. Once the `expire_time` has passed, Cloud Bigtable will delete the backup and free the resources used by the backup.
  required final pulumi.Input<String> expireTime,
  required final pulumi.Input<String> instanceId,

  /// A globally unique identifier for the backup which cannot be changed. Values are of the form `projects/{project}/instances/{instance}/clusters/{cluster}/ backups/_a-zA-Z0-9*` The final segment of the name must be between 1 and 50 characters in length. The backup is stored in the cluster identified by the prefix of the backup name of the form `projects/{project}/instances/{instance}/clusters/{cluster}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Immutable. Name of the table from which this backup was created. This needs to be in the same instance as the backup. Values are of the form `projects/{project}/instances/{instance}/tables/{source_table}`.
  required final pulumi.Input<String> sourceTable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': backupId,
      'clusterId': clusterId,
      'expireTime': expireTime,
      'instanceId': instanceId,
      'name': ?name,
      'project': ?project,
      'sourceTable': sourceTable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeInput(map['backupId'], pulumi.decodeString),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceTable: pulumi.decodeInput(map['sourceTable'], pulumi.decodeString),
    );
  }
}
