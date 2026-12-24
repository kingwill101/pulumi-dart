// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'day_of_week.dart';

/// The recurrence schedule occurrence.
class const RecurrenceScheduleOccurrence({
  /// The day of the week.
  final pulumi.Input<DayOfWeek?>? day,

  /// The occurrence.
  final pulumi.Input<int?>? occurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'day': ?pulumi.Input.mapOptionalInputValue<DayOfWeek, String>(
        day,
        (value) => value.wireValue,
      ),
      'occurrence': ?occurrence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeEnumOptionalInput(map['day'], DayOfWeek.fromValue),
      occurrence: pulumi.decodeOptionalInput(
        map['occurrence'],
        pulumi.decodeInt,
      ),
    );
  }
}
