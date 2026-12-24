// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_policy_rule_rollout_restriction_time_windows_weekly_window_end_time.dart';
import 'deploy_policy_rule_rollout_restriction_time_windows_weekly_window_start_time.dart';

class const DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindow({
  /// Days of week. If left empty, all days of the week will be included.
  /// Each value may be one of: `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, `SUNDAY`.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// End time (exclusive). Use 24:00 to indicate midnight. If you specify endTime you must also specify startTime. If left empty, this will block for the entire day for the days specified in daysOfWeek.
  /// Structure is documented below.
  final pulumi.Input<
    DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowEndTime?
  >?
  endTime,

  /// Start time (inclusive). Use 00:00 for the beginning of the day. If you specify startTime you must also specify endTime. If left empty, this will block for the entire day for the days specified in daysOfWeek.
  /// Structure is documented below.
  final pulumi.Input<
    DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowStartTime?
  >?
  startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': ?daysOfWeeks,
      'endTime':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowEndTime,
            Map<String, dynamic>
          >(endTime, (value) => value.toMap()),
      'startTime':
          ?pulumi.Input.mapOptionalInputValue<
            DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowStartTime,
            Map<String, dynamic>
          >(startTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endTime: pulumi.decodeOptionalObjectInput(
        map['endTime'],
        DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowEndTime
            .fromMap,
      ),
      startTime: pulumi.decodeOptionalObjectInput(
        map['startTime'],
        DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindowStartTime
            .fromMap,
      ),
    );
  }
}
