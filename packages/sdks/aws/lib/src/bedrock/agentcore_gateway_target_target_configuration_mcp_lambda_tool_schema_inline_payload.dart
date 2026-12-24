// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_inline_payload_input_schema.dart';
import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_inline_payload_output_schema.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayload({
  /// Description of what the tool does.
  required final pulumi.Input<String> description,

  /// Schema for the tool's input. See `inputSchema` Block below.
  required final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchema
  >
  inputSchema,

  /// Name of the tool.
  required final pulumi.Input<String> name,

  /// Schema for the tool's output. See `outputSchema` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadOutputSchema?
  >?
  outputSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'inputSchema':
          pulumi.Input.mapInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchema,
            Map<String, dynamic>
          >(inputSchema, (value) => value.toMap()),
      'name': name,
      'outputSchema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadOutputSchema,
            Map<String, dynamic>
          >(outputSchema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      inputSchema: pulumi.decodeObjectInput(
        map['inputSchema'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadInputSchema
            .fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputSchema: pulumi.decodeOptionalObjectInput(
        map['outputSchema'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayloadOutputSchema
            .fromMap,
      ),
    );
  }
}
