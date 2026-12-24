// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A container group or container instance event.
class const EventResponse({
  /// The count of the event.
  required final pulumi.Input<int> count,

  /// The date-time of the earliest logged event.
  required final pulumi.Input<String> firstTimestamp,

  /// The date-time of the latest logged event.
  required final pulumi.Input<String> lastTimestamp,

  /// The event message.
  required final pulumi.Input<String> message,

  /// The event name.
  required final pulumi.Input<String> name,

  /// The event type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'firstTimestamp': firstTimestamp,
      'lastTimestamp': lastTimestamp,
      'message': message,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      firstTimestamp: pulumi.decodeInput(
        map['firstTimestamp'],
        pulumi.decodeString,
      ),
      lastTimestamp: pulumi.decodeInput(
        map['lastTimestamp'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
