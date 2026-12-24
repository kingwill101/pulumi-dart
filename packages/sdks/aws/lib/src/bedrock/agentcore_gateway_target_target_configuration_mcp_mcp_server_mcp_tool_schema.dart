// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_mcp_server_mcp_tool_schema_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_mcp_mcp_server_mcp_tool_schema_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchema({
  /// Inline tool schema payload. The `inlinePayload` block requires a `payload` (string) containing the MCP tool schema definition.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaInlinePayload?
  >?
  inlinePayload,

  /// S3 location of the tool schema. See `target_configuration.mcp.mcp_server.mcp_tool_schema.s3` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayload':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaInlinePayload,
            Map<String, dynamic>
          >(inlinePayload, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayload: pulumi.decodeOptionalObjectInput(
        map['inlinePayload'],
        AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaInlinePayload
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationMcpMcpServerMcpToolSchemaS3
            .fromMap,
      ),
    );
  }
}
