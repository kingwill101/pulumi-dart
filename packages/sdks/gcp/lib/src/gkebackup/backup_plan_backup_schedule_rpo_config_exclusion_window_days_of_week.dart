// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupScheduleRpoConfigExclusionWindowDaysOfWeek({
  /// A list of days of week.
  /// Each value may be one of: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  final pulumi.Input<List<String>?>? daysOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'daysOfWeeks': ?daysOfWeeks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
