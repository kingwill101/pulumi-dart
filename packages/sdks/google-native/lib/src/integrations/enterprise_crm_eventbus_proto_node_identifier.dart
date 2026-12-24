// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_node_identifier_element_type.dart';

/// Represents a node identifier (type + id). Next highest id: 3
class const EnterpriseCrmEventbusProtoNodeIdentifier({
  /// Configuration of the edge.
  final pulumi.Input<String?>? elementIdentifier,

  /// Destination node where the edge ends. It can only be a task config.
  final pulumi.Input<EnterpriseCrmEventbusProtoNodeIdentifierElementType?>?
  elementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementIdentifier': ?elementIdentifier,
      'elementType':
          ?pulumi.Input.mapOptionalInputValue<
            EnterpriseCrmEventbusProtoNodeIdentifierElementType,
            String
          >(elementType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementIdentifier: pulumi.decodeOptionalInput(
        map['elementIdentifier'],
        pulumi.decodeString,
      ),
      elementType: pulumi.decodeEnumOptionalInput(
        map['elementType'],
        EnterpriseCrmEventbusProtoNodeIdentifierElementType.fromValue,
      ),
    );
  }
}
