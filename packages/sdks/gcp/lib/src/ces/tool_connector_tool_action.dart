// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_connector_tool_action_entity_operation.dart';

class const ToolConnectorToolAction({
  /// (Output)
  /// ID of a Connection action for the tool to use.
  final pulumi.Input<String?>? connectionActionId,

  /// (Output)
  /// Entity operation configuration for the tool to use.
  /// Structure is documented below.
  final pulumi.Input<List<ToolConnectorToolActionEntityOperation>?>?
  entityOperations,

  /// (Output)
  /// Entity fields to use as inputs for the operation.
  final pulumi.Input<List<String>?>? inputFields,

  /// (Output)
  /// Entity fields to return from the operation.
  final pulumi.Input<List<String>?>? outputFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionActionId': ?connectionActionId,
      'entityOperations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ToolConnectorToolActionEntityOperation>,
            List<Map<String, dynamic>>
          >(
            entityOperations,
            (value) =>
                pulumi.Input.encodeList<
                  ToolConnectorToolActionEntityOperation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputFields': ?inputFields,
      'outputFields': ?outputFields,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionActionId: pulumi.decodeOptionalInput(
        map['connectionActionId'],
        pulumi.decodeString,
      ),
      entityOperations: pulumi.decodeOptionalInput(
        map['entityOperations'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolConnectorToolActionEntityOperation.fromMap,
        ),
      ),
      inputFields: pulumi.decodeOptionalInput(
        map['inputFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputFields: pulumi.decodeOptionalInput(
        map['outputFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
