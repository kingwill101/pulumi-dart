// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Weekly retention format.
class const WeeklyRetentionFormatResponse({
  /// List of days of the week.
  final pulumi.Input<List<String>?>? daysOfTheWeek,

  /// List of weeks of month.
  final pulumi.Input<List<String>?>? weeksOfTheMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfTheWeek': ?daysOfTheWeek,
      'weeksOfTheMonth': ?weeksOfTheMonth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfTheWeek: pulumi.decodeOptionalInput(
        map['daysOfTheWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weeksOfTheMonth: pulumi.decodeOptionalInput(
        map['weeksOfTheMonth'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
