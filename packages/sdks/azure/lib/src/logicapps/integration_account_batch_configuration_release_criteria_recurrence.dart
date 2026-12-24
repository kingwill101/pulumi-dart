// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_batch_configuration_release_criteria_recurrence_schedule.dart';

class const IntegrationAccountBatchConfigurationReleaseCriteriaRecurrence({
  /// The end time of the schedule, formatted as an RFC3339 string.
  final pulumi.Input<String?>? endTime,

  /// The frequency of the schedule. Possible values are `Day`, `Hour`, `Minute`, `Month`, `NotSpecified`, `Second`, `Week` and `Year`.
  required final pulumi.Input<String> frequency,

  /// The number of `frequency`s between runs.
  required final pulumi.Input<int> interval,

  /// A `schedule` block as documented below.
  final pulumi.Input<
    IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceSchedule?
  >?
  schedule,

  /// The start time of the schedule, formatted as an RFC3339 string.
  final pulumi.Input<String?>? startTime,

  /// The timezone of the start/end time.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'frequency': frequency,
      'interval': interval,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'startTime': ?startTime,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceSchedule
            .fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
