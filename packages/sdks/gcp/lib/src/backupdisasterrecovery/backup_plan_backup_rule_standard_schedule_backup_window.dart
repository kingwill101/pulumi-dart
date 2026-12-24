// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupRuleStandardScheduleBackupWindow({
  /// The hour of the day (1-24) when the window ends, for example, if the value of end hour of the day is 10, that means the backup window end time is 10:00.
  /// The end hour of the day should be greater than the start
  final pulumi.Input<int?>? endHourOfDay,

  /// The hour of the day (0-23) when the window starts, for example, if the value of the start hour of the day is 6, that means the backup window starts at 6:00.
  required final pulumi.Input<int> startHourOfDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endHourOfDay': ?endHourOfDay,
      'startHourOfDay': startHourOfDay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endHourOfDay: pulumi.decodeOptionalInput(
        map['endHourOfDay'],
        pulumi.decodeInt,
      ),
      startHourOfDay: pulumi.decodeInput(
        map['startHourOfDay'],
        pulumi.decodeInt,
      ),
    );
  }
}
