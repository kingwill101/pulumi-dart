// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracle_autonomous_database_backup_autonomous_database_backup_args_doc}
/// The set of arguments for AutonomousDatabaseBackup.
/// {@endtemplate}
/// {@macro pulumi_oracle_autonomous_database_backup_autonomous_database_backup_args_doc}
class const AutonomousDatabaseBackupArgs({
  /// The azureId of the Autonomous Database that this backup is for. Changing this forces a new resource to be created.
  required final pulumi.Input<String> autonomousDatabaseId,

  /// The display name of the Autonomous Database Backup. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// (Updatable) The number of days to retain the backup. Must be between 90 and 3650 days.
  required final pulumi.Input<int> retentionPeriodInDays,

  /// The type of backup to create.Currently, only `LongTerm` backup operations are supported through the Oracle database At azure service. Defaults to `LongTerm`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDatabaseId': autonomousDatabaseId,
      'name': ?name,
      'retentionPeriodInDays': retentionPeriodInDays,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabaseId: pulumi.decodeInput(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
