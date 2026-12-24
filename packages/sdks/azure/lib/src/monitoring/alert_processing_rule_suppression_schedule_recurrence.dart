// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_suppression_schedule_recurrence_daily.dart';
import 'alert_processing_rule_suppression_schedule_recurrence_monthly.dart';
import 'alert_processing_rule_suppression_schedule_recurrence_weekly.dart';

class const AlertProcessingRuleSuppressionScheduleRecurrence({
  /// One or more `daily` blocks as defined above.
  final pulumi.Input<
    List<AlertProcessingRuleSuppressionScheduleRecurrenceDaily>?
  >?
  dailies,

  /// One or more `monthly` blocks as defined above.
  final pulumi.Input<
    List<AlertProcessingRuleSuppressionScheduleRecurrenceMonthly>?
  >?
  monthlies,

  /// One or more `weekly` blocks as defined below.
  final pulumi.Input<
    List<AlertProcessingRuleSuppressionScheduleRecurrenceWeekly>?
  >?
  weeklies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleSuppressionScheduleRecurrenceDaily>,
            List<Map<String, dynamic>>
          >(
            dailies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleSuppressionScheduleRecurrenceDaily,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monthlies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleSuppressionScheduleRecurrenceMonthly>,
            List<Map<String, dynamic>>
          >(
            monthlies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleSuppressionScheduleRecurrenceMonthly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weeklies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertProcessingRuleSuppressionScheduleRecurrenceWeekly>,
            List<Map<String, dynamic>>
          >(
            weeklies,
            (value) =>
                pulumi.Input.encodeList<
                  AlertProcessingRuleSuppressionScheduleRecurrenceWeekly,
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
          AlertProcessingRuleSuppressionScheduleRecurrenceDaily.fromMap,
        ),
      ),
      monthlies: pulumi.decodeOptionalInput(
        map['monthlies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertProcessingRuleSuppressionScheduleRecurrenceMonthly.fromMap,
        ),
      ),
      weeklies: pulumi.decodeOptionalInput(
        map['weeklies'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertProcessingRuleSuppressionScheduleRecurrenceWeekly.fromMap,
        ),
      ),
    );
  }
}
