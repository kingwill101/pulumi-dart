// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_action_group_schedule_recurrence.dart';

class const AlertProcessingRuleActionGroupSchedule({
  /// Specifies the Alert Processing Rule effective start time (Y-m-d'T'H:M:S).
  final pulumi.Input<String?>? effectiveFrom,

  /// Specifies the Alert Processing Rule effective end time (Y-m-d'T'H:M:S).
  final pulumi.Input<String?>? effectiveUntil,

  /// A `recurrence` block as defined above.
  final pulumi.Input<AlertProcessingRuleActionGroupScheduleRecurrence?>?
  recurrence,

  /// The time zone (e.g. Pacific Standard time, Eastern Standard Time). Defaults to `UTC`. [possible values are defined here](https://docs.microsoft.com/en-us/previous-versions/windows/embedded/ms912391(v=winembedded.11)).
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveFrom': ?effectiveFrom,
      'effectiveUntil': ?effectiveUntil,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupScheduleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveFrom: pulumi.decodeOptionalInput(
        map['effectiveFrom'],
        pulumi.decodeString,
      ),
      effectiveUntil: pulumi.decodeOptionalInput(
        map['effectiveUntil'],
        pulumi.decodeString,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        AlertProcessingRuleActionGroupScheduleRecurrence.fromMap,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
