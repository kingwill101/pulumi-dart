// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Event represents a single event to a watched resource.
class const WatchEventPatch({
  /// Object is:
  /// * If Type is Added or Modified: the new state of the object.
  /// * If Type is Deleted: the state of the object immediately before deletion.
  /// * If Type is Error: *Status is recommended; other types may make sense
  /// depending on context.
  final pulumi.Input<dynamic>? object_,
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'object': ?object_, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      object_: pulumi.decodeOptionalInput(map['object'], (value) => value),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
