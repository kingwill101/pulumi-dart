// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_batch_configuration_release_criteria_recurrence_schedule_monthly.dart';

class const IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceSchedule({
  /// A list containing a single item, which specifies the Hour interval at which this recurrence should be triggered.
  final pulumi.Input<List<int>?>? hours,

  /// A list containing a single item which specifies the Minute interval at which this recurrence should be triggered.
  final pulumi.Input<List<int>?>? minutes,

  /// A list of days of the month that the job should execute on.
  final pulumi.Input<List<int>?>? monthDays,

  /// A `monthly` block as documented below.
  final pulumi.Input<
    List<
      IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceScheduleMonthly
    >?
  >?
  monthlies,

  /// A list of days of the week that the job should execute on. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` and `Saturday`.
  final pulumi.Input<List<String>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': ?hours,
      'minutes': ?minutes,
      'monthDays': ?monthDays,
      'monthlies':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceScheduleMonthly
            >,
            List<Map<String, dynamic>>
          >(
            monthlies,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceScheduleMonthly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weekDays': ?weekDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(
        map['hours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      minutes: pulumi.decodeOptionalInput(
        map['minutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthDays: pulumi.decodeOptionalInput(
        map['monthDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlies: pulumi.decodeOptionalInput(
        map['monthlies'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationAccountBatchConfigurationReleaseCriteriaRecurrenceScheduleMonthly
              .fromMap,
        ),
      ),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
