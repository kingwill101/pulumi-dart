// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deploy_policy_rule_rollout_restriction_time_windows_one_time_window.dart';
import 'deploy_policy_rule_rollout_restriction_time_windows_weekly_window.dart';

class const DeployPolicyRuleRolloutRestrictionTimeWindows({
  /// One-time windows within which actions are restricted.
  /// Structure is documented below.
  final pulumi.Input<
    List<DeployPolicyRuleRolloutRestrictionTimeWindowsOneTimeWindow>?
  >?
  oneTimeWindows,

  /// The time zone in IANA format IANA Time Zone Database (e.g. America/New_York).
  required final pulumi.Input<String> timeZone,

  /// Recurring weekly windows within which actions are restricted.
  /// Structure is documented below.
  final pulumi.Input<
    List<DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindow>?
  >?
  weeklyWindows,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'oneTimeWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeployPolicyRuleRolloutRestrictionTimeWindowsOneTimeWindow>,
            List<Map<String, dynamic>>
          >(
            oneTimeWindows,
            (value) =>
                pulumi.Input.encodeList<
                  DeployPolicyRuleRolloutRestrictionTimeWindowsOneTimeWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': timeZone,
      'weeklyWindows':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindow>,
            List<Map<String, dynamic>>
          >(
            weeklyWindows,
            (value) =>
                pulumi.Input.encodeList<
                  DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oneTimeWindows: pulumi.decodeOptionalInput(
        map['oneTimeWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          DeployPolicyRuleRolloutRestrictionTimeWindowsOneTimeWindow.fromMap,
        ),
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      weeklyWindows: pulumi.decodeOptionalInput(
        map['weeklyWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          DeployPolicyRuleRolloutRestrictionTimeWindowsWeeklyWindow.fromMap,
        ),
      ),
    );
  }
}
