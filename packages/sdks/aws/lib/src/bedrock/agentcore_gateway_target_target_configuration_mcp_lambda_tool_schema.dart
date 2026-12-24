// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_mcp_lambda_tool_schema_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchema({
  /// Inline tool definition. See `target_configuration.mcp.lambda.tool_schema.inline_payload` Block below.
  final pulumi.Input<
    List<
      AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayload
    >?
  >?
  inlinePayloads,

  /// S3-based tool definition. See `target_configuration.mcp.lambda.tool_schema.s3` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayloads':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayload
            >,
            List<Map<String, dynamic>>
          >(
            inlinePayloads,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayload,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayloads: pulumi.decodeOptionalInput(
        map['inlinePayloads'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaInlinePayload
              .fromMap,
        ),
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationMcpLambdaToolSchemaS3.fromMap,
      ),
    );
  }
}
