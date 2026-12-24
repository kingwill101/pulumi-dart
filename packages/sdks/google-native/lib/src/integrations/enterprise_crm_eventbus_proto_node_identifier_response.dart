// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a node identifier (type + id). Next highest id: 3
class const EnterpriseCrmEventbusProtoNodeIdentifierResponse({
  /// Configuration of the edge.
  required final pulumi.Input<String> elementIdentifier,

  /// Destination node where the edge ends. It can only be a task config.
  required final pulumi.Input<String> elementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementIdentifier': elementIdentifier,
      'elementType': elementType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementIdentifier: pulumi.decodeInput(
        map['elementIdentifier'],
        pulumi.decodeString,
      ),
      elementType: pulumi.decodeInput(map['elementType'], pulumi.decodeString),
    );
  }
}
