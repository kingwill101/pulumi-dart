// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a daily schedule.
class const DayDetailsResponse({
  /// The time of day the schedule will occur.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'time': ?time};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
