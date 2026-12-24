// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobMaxRecurrenceResponse({
  /// Gets or sets the frequency of recurrence (second, minute, hour, day, week, month).
  final pulumi.Input<String?>? frequency,

  /// Gets or sets the interval between retries.
  final pulumi.Input<int?>? interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'frequency': ?frequency, 'interval': ?interval};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
    );
  }
}
