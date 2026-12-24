// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_open_api_schema_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_mcp_open_api_schema_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchema({
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaInlinePayload?
  >?
  inlinePayload,
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayload':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaInlinePayload,
            Map<String, dynamic>
          >(inlinePayload, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayload: pulumi.decodeOptionalObjectInput(
        map['inlinePayload'],
        AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaInlinePayload
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationMcpOpenApiSchemaS3.fromMap,
      ),
    );
  }
}
