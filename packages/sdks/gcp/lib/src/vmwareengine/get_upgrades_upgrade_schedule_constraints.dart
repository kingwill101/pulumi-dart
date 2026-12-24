// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade_schedule_constraints_disallowed_intervals.dart';
import 'get_upgrades_upgrade_schedule_constraints_reschedule_date_range.dart';

class const GetUpgradesUpgradeScheduleConstraints({
  /// A list of intervals in which maintenance windows are not allowed.
  required final pulumi.Input<
    GetUpgradesUpgradeScheduleConstraintsDisallowedIntervals
  >
  disallowedIntervals,

  /// Minimum number of hours must be allotted for the upgrade activities for each selected day.
  required final pulumi.Input<int> minHoursDay,

  /// The minimum number of weekly hours must be allotted for the upgrade activities.
  required final pulumi.Input<int> minHoursWeek,

  /// The user can only reschedule an upgrade that starts within this range.
  required final pulumi.Input<
    GetUpgradesUpgradeScheduleConstraintsRescheduleDateRange
  >
  rescheduleDateRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disallowedIntervals':
          pulumi.Input.mapInputValue<
            GetUpgradesUpgradeScheduleConstraintsDisallowedIntervals,
            Map<String, dynamic>
          >(disallowedIntervals, (value) => value.toMap()),
      'minHoursDay': minHoursDay,
      'minHoursWeek': minHoursWeek,
      'rescheduleDateRange':
          pulumi.Input.mapInputValue<
            GetUpgradesUpgradeScheduleConstraintsRescheduleDateRange,
            Map<String, dynamic>
          >(rescheduleDateRange, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disallowedIntervals: pulumi.decodeObjectInput(
        map['disallowedIntervals'],
        GetUpgradesUpgradeScheduleConstraintsDisallowedIntervals.fromMap,
      ),
      minHoursDay: pulumi.decodeInput(map['minHoursDay'], pulumi.decodeInt),
      minHoursWeek: pulumi.decodeInput(map['minHoursWeek'], pulumi.decodeInt),
      rescheduleDateRange: pulumi.decodeObjectInput(
        map['rescheduleDateRange'],
        GetUpgradesUpgradeScheduleConstraintsRescheduleDateRange.fromMap,
      ),
    );
  }
}
