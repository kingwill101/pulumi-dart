// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Event represents a single event to a watched resource.
class const WatchEvent({
  /// Object is:
  /// * If Type is Added or Modified: the new state of the object.
  /// * If Type is Deleted: the state of the object immediately before deletion.
  /// * If Type is Error: *Status is recommended; other types may make sense
  /// depending on context.
  required final pulumi.Input<dynamic> object_,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'object': object_, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      object_: pulumi.decodeInput(map['object'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
