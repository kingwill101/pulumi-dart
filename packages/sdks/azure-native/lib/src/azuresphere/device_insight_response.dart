// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Device insight report.
class const DeviceInsightResponse({
  /// Event description
  required final pulumi.Input<String> description,

  /// Device ID
  required final pulumi.Input<String> deviceId,

  /// Event end timestamp
  required final pulumi.Input<String> endTimestampUtc,

  /// Event category
  required final pulumi.Input<String> eventCategory,

  /// Event class
  required final pulumi.Input<String> eventClass,

  /// Event count
  required final pulumi.Input<int> eventCount,

  /// Event type
  required final pulumi.Input<String> eventType,

  /// Event start timestamp
  required final pulumi.Input<String> startTimestampUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'deviceId': deviceId,
      'endTimestampUtc': endTimestampUtc,
      'eventCategory': eventCategory,
      'eventClass': eventClass,
      'eventCount': eventCount,
      'eventType': eventType,
      'startTimestampUtc': startTimestampUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      endTimestampUtc: pulumi.decodeInput(
        map['endTimestampUtc'],
        pulumi.decodeString,
      ),
      eventCategory: pulumi.decodeInput(
        map['eventCategory'],
        pulumi.decodeString,
      ),
      eventClass: pulumi.decodeInput(map['eventClass'], pulumi.decodeString),
      eventCount: pulumi.decodeInput(map['eventCount'], pulumi.decodeInt),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      startTimestampUtc: pulumi.decodeInput(
        map['startTimestampUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
