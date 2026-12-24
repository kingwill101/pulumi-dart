// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_action_group_schedule_recurrence_daily.dart';
import 'alert_processing_rule_action_group_schedule_recurrence_monthly.dart';
import 'alert_processing_rule_action_group_schedule_recurrence_weekly.dart';

class const AlertProcessingRuleActionGroupScheduleRecurrence({
  /// One or more `daily` blocks as defined above.
  final pulumi.Input<
    List<AlertProcessingRuleActionGroupScheduleRecurrenceDaily>?
  >?
  dailies,

  /// One or more `monthly` blocks as defined above.
  final pulumi.Input<
    List<AlertProcessingRuleActionGroupScheduleRecurrenceMonthly>?
  >?
  monthlies,

  /// One or more `weekly` blocks as defined below.
  final pulumi.Input<
    List<AlertProcessingRuleActionGroupScheduleRecurrenceWeekly>?
  >?
  weeklies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleActionGroupScheduleRecurrenceDaily>,
            List<Map<String, dynamic>>
          >(
            dailies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleActionGroupScheduleRecurrenceDaily,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monthlies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleActionGroupScheduleRecurrenceMonthly>,
            List<Map<String, dynamic>>
          >(
            monthlies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleActionGroupScheduleRecurrenceMonthly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleActionGroupScheduleRecurrenceWeekly>,
            List<Map<String, dynamic>>
          >(
            weeklies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleActionGroupScheduleRecurrenceWeekly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailies: pulumi.decodeOptionalInput(
        map['dailies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertProcessingRuleActionGroupScheduleRecurrenceDaily.fromMap,
        ),
      ),
      monthlies: pulumi.decodeOptionalInput(
        map['monthlies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertProcessingRuleActionGroupScheduleRecurrenceMonthly.fromMap,
        ),
      ),
      weeklies: pulumi.decodeOptionalInput(
        map['weeklies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertProcessingRuleActionGroupScheduleRecurrenceWeekly.fromMap,
        ),
      ),
    );
  }
}
