// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventSource contains information for an event.
class const EventSourcePatch({
  /// Component from which the event is generated.
  final pulumi.Input<String?>? component,

  /// Node name on which the event is generated.
  final pulumi.Input<String?>? host,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'component': ?component, 'host': ?host};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      component: pulumi.decodeOptionalInput(
        map['component'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
    );
  }
}
