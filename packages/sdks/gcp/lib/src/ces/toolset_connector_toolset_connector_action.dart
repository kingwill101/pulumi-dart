// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'toolset_connector_toolset_connector_action_entity_operation.dart';

class const ToolsetConnectorToolsetConnectorAction({
  /// ID of a Connection action for the tool to use.
  final pulumi.Input<String?>? connectionActionId,

  /// Entity operation configuration for the tool to use.
  /// Structure is documented below.
  final pulumi.Input<ToolsetConnectorToolsetConnectorActionEntityOperation?>?
  entityOperation,

  /// Entity fields to use as inputs for the operation.
  final pulumi.Input<List<String>?>? inputFields,

  /// Entity fields to return from the operation.
  final pulumi.Input<List<String>?>? outputFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionActionId': ?connectionActionId,
      'entityOperation':
          ?pulumi.Input.mapOptionalInputValue<
            ToolsetConnectorToolsetConnectorActionEntityOperation,
            Map<String, dynamic>
          >(entityOperation, (value) => value.toMap()),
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
      entityOperation: pulumi.decodeOptionalObjectInput(
        map['entityOperation'],
        ToolsetConnectorToolsetConnectorActionEntityOperation.fromMap,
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
