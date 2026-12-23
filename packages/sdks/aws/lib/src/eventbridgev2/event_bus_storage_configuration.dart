// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class EventBusStorageConfiguration {
  /// Number of days events are retained on the event bus.
  final pulumi.Input<int> retentionPeriodInDays;

  /// Creates a new [EventBusStorageConfiguration].
  /// [retentionPeriodInDays] Number of days events are retained on the event bus.
  const EventBusStorageConfiguration({
    required this.retentionPeriodInDays,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retentionPeriodInDays': retentionPeriodInDays,
    };
  }

  factory EventBusStorageConfiguration.fromMap(Map<String, dynamic> map) {
    return EventBusStorageConfiguration(
      retentionPeriodInDays: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['retentionPeriodInDays'])),
    );
  }
}
