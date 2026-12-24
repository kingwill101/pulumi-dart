// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_schedule_schedule_monthly.dart';

class const TriggerScheduleSchedule({
  /// Day(s) of the month on which the trigger is scheduled. This value can be specified with a monthly frequency only.
  final pulumi.Input<List<int>?>? daysOfMonths,

  /// Days of the week on which the trigger is scheduled. This value can be specified only with a weekly frequency.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// Hours of the day on which the trigger is scheduled.
  final pulumi.Input<List<int>?>? hours,

  /// Minutes of the hour on which the trigger is scheduled.
  final pulumi.Input<List<int>?>? minutes,

  /// A `monthly` block as documented below, which specifies the days of the month on which the trigger is scheduled. The value can be specified only with a monthly frequency.
  final pulumi.Input<List<TriggerScheduleScheduleMonthly>?>? monthlies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonths': ?daysOfMonths,
      'daysOfWeeks': ?daysOfWeeks,
      'hours': ?hours,
      'minutes': ?minutes,
      'monthlies':
          ?pulumi.Input.mapOptionalInputValue<
            List<TriggerScheduleScheduleMonthly>,
            List<Map<String, dynamic>>
          >(
            monthlies,
            (value) =>
                pulumi.Input.encodeList<
                  TriggerScheduleScheduleMonthly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonths: pulumi.decodeOptionalInput(
        map['daysOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hours: pulumi.decodeOptionalInput(
        map['hours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      minutes: pulumi.decodeOptionalInput(
        map['minutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlies: pulumi.decodeOptionalInput(
        map['monthlies'],
        (value) => pulumi.decodeObjectList(
          value,
          TriggerScheduleScheduleMonthly.fromMap,
        ),
      ),
    );
  }
}
