// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleWeeklyRecurrence({
  /// The time when the schedule takes effect.
  required final pulumi.Input<String> time,

  /// A list of days that this schedule takes effect . Possible values include `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`.
  final pulumi.Input<List<String>?>? weekDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'time': time, 'weekDays': ?weekDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
      weekDays: pulumi.decodeOptionalInput(
        map['weekDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
