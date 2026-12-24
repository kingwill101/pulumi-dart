// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recurrence_frequency.dart';

class const JobMaxRecurrence({
  /// Gets or sets the frequency of recurrence (second, minute, hour, day, week, month).
  final pulumi.Input<RecurrenceFrequency?>? frequency,

  /// Gets or sets the interval between retries.
  final pulumi.Input<int?>? interval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency':
          ?pulumi.Input.mapOptionalInputValue<RecurrenceFrequency, String>(
            frequency,
            (value) => value.wireValue,
          ),
      'interval': ?interval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeEnumOptionalInput(
        map['frequency'],
        RecurrenceFrequency.fromValue,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
    );
  }
}
