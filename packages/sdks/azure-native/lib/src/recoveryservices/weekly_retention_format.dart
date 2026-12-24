// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';
import 'week_of_month.dart';

/// Weekly retention format.
class const WeeklyRetentionFormat({
  /// List of days of the week.
  final pulumi.Input<List<DayOfWeek>?>? daysOfTheWeek,

  /// List of weeks of month.
  final pulumi.Input<List<WeekOfMonth>?>? weeksOfTheMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfTheWeek':
          ?pulumi.Input.mapOptionalInputValue<List<DayOfWeek>, List<String>>(
            daysOfTheWeek,
            (value) => pulumi.Input.encodeList<DayOfWeek, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'weeksOfTheMonth':
          ?pulumi.Input.mapOptionalInputValue<List<WeekOfMonth>, List<String>>(
            weeksOfTheMonth,
            (value) => pulumi.Input.encodeList<WeekOfMonth, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfTheWeek: pulumi.decodeOptionalInput(
        map['daysOfTheWeek'],
        (value) => pulumi.decodeEnumList(value, DayOfWeek.fromValue),
      ),
      weeksOfTheMonth: pulumi.decodeOptionalInput(
        map['weeksOfTheMonth'],
        (value) => pulumi.decodeEnumList(value, WeekOfMonth.fromValue),
      ),
    );
  }
}
