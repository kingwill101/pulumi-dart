// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CDC policy recurrence details.
class const MapperPolicyRecurrenceResponse({
  /// Frequency of period in terms of 'Hour', 'Minute' or 'Second'.
  final pulumi.Input<String?>? frequency,

  /// Actual interval value as per chosen frequency.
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
