// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_mcp_smithy_model_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_mcp_smithy_model_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationMcpSmithyModel({
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelInlinePayload?
  >?
  inlinePayload,
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayload':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelInlinePayload,
            Map<String, dynamic>
          >(inlinePayload, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayload: pulumi.decodeOptionalObjectInput(
        map['inlinePayload'],
        AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelInlinePayload
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationMcpSmithyModelS3.fromMap,
      ),
    );
  }
}
