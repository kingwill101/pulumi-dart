// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_backup_run_get_backup_run_args_doc}
/// Arguments for getBackupRun.
/// {@endtemplate}
/// {@macro pulumi_sql_get_backup_run_get_backup_run_args_doc}
class const GetBackupRunArgs({
  /// The identifier for this backup run. Unique only for a specific Cloud SQL instance.
  /// If left empty and multiple backups exist for the instance, `mostRecent` must be set to `true`.
  final pulumi.Input<int?>? backupId,

  /// The name of the instance the backup is taken from.
  required final pulumi.Input<String> instance,

  /// Toggles use of the most recent backup run if multiple backups exist for a
  /// Cloud SQL instance.
  final pulumi.Input<bool?>? mostRecent,

  /// The project to list instances for. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': ?backupId,
      'instance': instance,
      'mostRecent': ?mostRecent,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeOptionalInput(map['backupId'], pulumi.decodeInt),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
