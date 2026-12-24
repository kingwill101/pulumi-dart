// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a weekly schedule.
class const WeekDetailsResponse({
  /// The time of the day the schedule will occur.
  final pulumi.Input<String?>? time,

  /// The days of the week for which the schedule is set (e.g. Sunday, Monday, Tuesday, etc.).
  final pulumi.Input<List<String>?>? weekdays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'time': ?time, 'weekdays': ?weekdays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
      weekdays: pulumi.decodeOptionalInput(
        map['weekdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
