// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1_weekly_recurrence.dart';

/// {@template pulumi_firestore_v1_backup_schedule_args_doc}
/// The set of arguments for BackupSchedule.
/// {@endtemplate}
/// {@macro pulumi_firestore_v1_backup_schedule_args_doc}
class const BackupScheduleArgs({
  /// For a schedule that runs daily at a specified time.
  final pulumi.Input<Map<String, dynamic>?>? dailyRecurrence,
  required final pulumi.Input<String> databaseId,
  final pulumi.Input<String?>? project,

  /// At what relative time in the future, compared to its creation time, the backup should be deleted, e.g. keep backups for 7 days.
  final pulumi.Input<String?>? retention,

  /// For a schedule that runs weekly on a specific day and time.
  final pulumi.Input<GoogleFirestoreAdminV1WeeklyRecurrence?>? weeklyRecurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyRecurrence': ?dailyRecurrence,
      'databaseId': databaseId,
      'project': ?project,
      'retention': ?retention,
      'weeklyRecurrence':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleFirestoreAdminV1WeeklyRecurrence,
            Map<String, dynamic>
          >(weeklyRecurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyRecurrence: pulumi.decodeOptionalInput(
        map['dailyRecurrence'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retention: pulumi.decodeOptionalInput(
        map['retention'],
        pulumi.decodeString,
      ),
      weeklyRecurrence: pulumi.decodeOptionalObjectInput(
        map['weeklyRecurrence'],
        GoogleFirestoreAdminV1WeeklyRecurrence.fromMap,
      ),
    );
  }
}
