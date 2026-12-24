// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_upgrades_upgrade_schedule_constraints_disallowed_intervals_end_time.dart';
import 'get_upgrades_upgrade_schedule_constraints_disallowed_intervals_start_time.dart';

class const GetUpgradesUpgradeScheduleConstraintsDisallowedIntervals({
  required final pulumi.Input<String> endDay,

  /// End of the edit window (RFC3339).
  required final pulumi.Input<
    GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsEndTime
  >
  endTime,
  required final pulumi.Input<String> startDay,

  /// Start of the edit window (RFC3339).
  required final pulumi.Input<
    GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsStartTime
  >
  startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDay': endDay,
      'endTime':
          pulumi.Input.mapInputValue<
            GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsEndTime,
            Map<String, dynamic>
          >(endTime, (value) => value.toMap()),
      'startDay': startDay,
      'startTime':
          pulumi.Input.mapInputValue<
            GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDay: pulumi.decodeInput(map['endDay'], pulumi.decodeString),
      endTime: pulumi.decodeObjectInput(
        map['endTime'],
        GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsEndTime.fromMap,
      ),
      startDay: pulumi.decodeInput(map['startDay'], pulumi.decodeString),
      startTime: pulumi.decodeObjectInput(
        map['startTime'],
        GetUpgradesUpgradeScheduleConstraintsDisallowedIntervalsStartTime
            .fromMap,
      ),
    );
  }
}
