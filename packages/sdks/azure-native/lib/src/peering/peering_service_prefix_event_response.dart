// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The details of the event associated with a prefix.
class const PeeringServicePrefixEventResponse({
  /// The description of the event associated with a prefix.
  required final pulumi.Input<String> eventDescription,

  /// The level of the event associated with a prefix.
  required final pulumi.Input<String> eventLevel,

  /// The summary of the event associated with a prefix.
  required final pulumi.Input<String> eventSummary,

  /// The timestamp of the event associated with a prefix.
  required final pulumi.Input<String> eventTimestamp,

  /// The type of the event associated with a prefix.
  required final pulumi.Input<String> eventType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventDescription': eventDescription,
      'eventLevel': eventLevel,
      'eventSummary': eventSummary,
      'eventTimestamp': eventTimestamp,
      'eventType': eventType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventDescription: pulumi.decodeInput(
        map['eventDescription'],
        pulumi.decodeString,
      ),
      eventLevel: pulumi.decodeInput(map['eventLevel'], pulumi.decodeString),
      eventSummary: pulumi.decodeInput(
        map['eventSummary'],
        pulumi.decodeString,
      ),
      eventTimestamp: pulumi.decodeInput(
        map['eventTimestamp'],
        pulumi.decodeString,
      ),
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
    );
  }
}
