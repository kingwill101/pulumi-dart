// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_inline_payload_input_schema_property_items.dart';
import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_inline_payload_input_schema_property_property.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaProperty({
  /// Description of the property.
  final pulumi.Input<String?>? description,

  /// Items definition for array properties. See `target_configuration.mcp.lambda.tool_schema.inline_payload.output_schema.property.items` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyItems?
  >?
  items,

  /// Name of the property.
  required final pulumi.Input<String> name,

  /// Set of nested property definitions for object properties. See `target_configuration.mcp.lambda.tool_schema.inline_payload.output_schema.property.property` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyProperty
    >?
  >?
  properties,

  /// Whether to mark this property as required. Defaults to `false`.
  final pulumi.Input<bool?>? required,

  /// Data type of the property.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'items':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyItems,
            Map<String, dynamic>
          >(items, (value) => value.toMap()),
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyProperty
            >,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'required': ?required,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      items: pulumi.decodeOptionalObjectInput(
        map['items'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyItems
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchemaPropertyProperty
              .fromMap,
        ),
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
