// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_version_tool_connector_spec_action_entity_operation.dart';

class const CxToolVersionToolConnectorSpecAction({
  /// ID of a Connection action for the tool to use. This field is part of a required union field `actionSpec`.
  final pulumi.Input<String?>? connectionActionId,

  /// Entity operation configuration for the tool to use. This field is part of a required union field `actionSpec`.
  /// Structure is documented below.
  final pulumi.Input<CxToolVersionToolConnectorSpecActionEntityOperation?>?
  entityOperation,

  /// Entity fields to use as inputs for the operation.
  /// If no fields are specified, all fields of the Entity will be used.
  final pulumi.Input<List<String>?>? inputFields,

  /// Entity fields to return from the operation.
  /// If no fields are specified, all fields of the Entity will be returned.
  final pulumi.Input<List<String>?>? outputFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionActionId': ?connectionActionId,
      'entityOperation':
          ?pulumi.Input.mapOptionalInputValue<
            CxToolVersionToolConnectorSpecActionEntityOperation,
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
        CxToolVersionToolConnectorSpecActionEntityOperation.fromMap,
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
