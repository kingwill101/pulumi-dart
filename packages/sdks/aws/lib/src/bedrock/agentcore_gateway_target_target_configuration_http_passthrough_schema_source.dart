// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_passthrough_schema_source_inline_payload.dart';
import 'agentcore_gateway_target_target_configuration_http_passthrough_schema_source_s3.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSource({
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceInlinePayload?
  >?
  inlinePayload,
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceS3?
  >?
  s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inlinePayload':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceInlinePayload,
            Map<String, dynamic>
          >(inlinePayload, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inlinePayload: pulumi.decodeOptionalObjectInput(
        map['inlinePayload'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceInlinePayload
            .fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSourceS3
            .fromMap,
      ),
    );
  }
}
