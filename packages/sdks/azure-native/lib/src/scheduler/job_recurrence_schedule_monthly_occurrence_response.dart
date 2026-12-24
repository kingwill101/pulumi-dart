// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobRecurrenceScheduleMonthlyOccurrenceResponse({
  /// Gets or sets the day. Must be one of monday, tuesday, wednesday, thursday, friday, saturday, sunday.
  final pulumi.Input<String?>? day,

  /// Gets or sets the occurrence. Must be between -5 and 5.
  final pulumi.Input<int?>? occurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': ?day, 'occurrence': ?occurrence};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeOptionalInput(map['day'], pulumi.decodeString),
      occurrence: pulumi.decodeOptionalInput(
        map['occurrence'],
        pulumi.decodeInt,
      ),
    );
  }
}
