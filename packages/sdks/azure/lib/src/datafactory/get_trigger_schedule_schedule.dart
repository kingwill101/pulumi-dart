// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_trigger_schedule_schedule_monthly.dart';

class const GetTriggerScheduleSchedule({
  /// Day(s) of the month on which the trigger is scheduled.
  required final pulumi.Input<List<int>> daysOfMonths,

  /// Day(s) of the week on which the trigger is scheduled.
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// Hours of the day on which the trigger is scheduled.
  required final pulumi.Input<List<int>> hours,

  /// Minutes of the hour on which the trigger is scheduled.
  required final pulumi.Input<List<int>> minutes,

  /// A `monthly` block as documented below, which specifies the days of the month on which the trigger is scheduled.
  required final pulumi.Input<List<GetTriggerScheduleScheduleMonthly>>
  monthlies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfMonths': daysOfMonths,
      'daysOfWeeks': daysOfWeeks,
      'hours': hours,
      'minutes': minutes,
      'monthlies':
          pulumi.Input.mapInputValue<
            List<GetTriggerScheduleScheduleMonthly>,
            List<Map<String, dynamic>>
          >(
            monthlies,
            (value) =>
                pulumi.Input.encodeList<
                  GetTriggerScheduleScheduleMonthly,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfMonths: pulumi.decodeInput(
        map['daysOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hours: pulumi.decodeInput(
        map['hours'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      minutes: pulumi.decodeInput(
        map['minutes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      monthlies: pulumi.decodeInput(
        map['monthlies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTriggerScheduleScheduleMonthly.fromMap,
        ),
      ),
    );
  }
}
