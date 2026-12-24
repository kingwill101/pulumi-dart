// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The recurrence schedule occurrence.
class const RecurrenceScheduleOccurrenceResponse({
  /// The day of the week.
  final pulumi.Input<String?>? day,

  /// The occurrence.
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
