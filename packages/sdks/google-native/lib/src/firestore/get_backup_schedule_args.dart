// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firestore_v1_get_backup_schedule_args_doc}
/// Arguments for getBackupSchedule.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1_get_backup_schedule_args_doc}
class const GetBackupScheduleArgs({
  required final pulumi.Input<String> backupScheduleId,
  required final pulumi.Input<String> databaseId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupScheduleId': backupScheduleId,
      'databaseId': databaseId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupScheduleId: pulumi.decodeInput(
        map['backupScheduleId'],
        pulumi.decodeString,
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
