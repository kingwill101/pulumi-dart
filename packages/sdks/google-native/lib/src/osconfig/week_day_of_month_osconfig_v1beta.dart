// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'week_day_of_month_day_of_week_osconfig_v1beta.dart';

/// Represents one week day in a month. An example is "the 4th Sunday".
class const WeekDayOfMonthOsconfigV1beta({
  /// A day of the week.
  required final pulumi.Input<WeekDayOfMonthDayOfWeekOsconfigV1beta> dayOfWeek,

  /// Optional. Represents the number of days before or after the given week day of month that the patch deployment is scheduled for. For example if `week_ordinal` and `day_of_week` values point to the second day of the month and this `day_offset` value is set to `3`, the patch deployment takes place three days after the second Tuesday of the month. If this value is negative, for example -5, the patches are deployed five days before before the second Tuesday of the month. Allowed values are in range [-30, 30].
  final pulumi.Input<int?>? dayOffset,

  /// Week number in a month. 1-4 indicates the 1st to 4th week of the month. -1 indicates the last week of the month.
  required final pulumi.Input<int> weekOrdinal,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek':
          pulumi.Input.mapInputValue<
            WeekDayOfMonthDayOfWeekOsconfigV1beta,
            String
          >(dayOfWeek, (value) => value.wireValue),
      'dayOffset': ?dayOffset,
      'weekOrdinal': weekOrdinal,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeEnumInput(
        map['dayOfWeek'],
        WeekDayOfMonthDayOfWeekOsconfigV1beta.fromValue,
      ),
      dayOffset: pulumi.decodeOptionalInput(map['dayOffset'], pulumi.decodeInt),
      weekOrdinal: pulumi.decodeInput(map['weekOrdinal'], pulumi.decodeInt),
    );
  }
}
