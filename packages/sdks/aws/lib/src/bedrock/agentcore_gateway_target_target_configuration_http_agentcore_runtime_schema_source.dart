// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_agentcore_runtime_schema_source_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_http_agentcore_runtime_schema_source_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSource({
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceInlinePayload?
  >?
  inlinePayload,
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayload':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceInlinePayload,
            Map<String, dynamic>
          >(inlinePayload, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayload: pulumi.decodeOptionalObjectInput(
        map['inlinePayload'],
        AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceInlinePayload
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchemaSourceS3
            .fromMap,
      ),
    );
  }
}
