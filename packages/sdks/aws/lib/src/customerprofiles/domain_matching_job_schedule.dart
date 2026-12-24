// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMatchingJobSchedule({
  /// The day when the Identity Resolution Job should run every week.
  required final pulumi.Input<String> dayOfTheWeek,

  /// The time when the Identity Resolution Job should run every week.
  required final pulumi.Input<String> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfTheWeek': dayOfTheWeek, 'time': time};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfTheWeek: pulumi.decodeInput(
        map['dayOfTheWeek'],
        pulumi.decodeString,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
    );
  }
}
