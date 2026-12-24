// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A container event.
class const ContainerEventResponse({
  /// The count of the event.
  final pulumi.Input<int?>? count,

  /// Date/time of the first event.
  final pulumi.Input<String?>? firstTimestamp,

  /// Date/time of the last event.
  final pulumi.Input<String?>? lastTimestamp,

  /// The event message
  final pulumi.Input<String?>? message,

  /// The name of the container event.
  final pulumi.Input<String?>? name,

  /// The event type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'firstTimestamp': ?firstTimestamp,
      'lastTimestamp': ?lastTimestamp,
      'message': ?message,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      firstTimestamp: pulumi.decodeOptionalInput(
        map['firstTimestamp'],
        pulumi.decodeString,
      ),
      lastTimestamp: pulumi.decodeOptionalInput(
        map['lastTimestamp'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
