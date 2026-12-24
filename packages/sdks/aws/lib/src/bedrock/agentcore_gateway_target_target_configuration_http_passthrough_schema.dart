// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_passthrough_schema_source.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchema({
  /// Configuration for the API schema. Supports exactly one of `inlinePayload` or `s3`. For HTTP targets, these blocks are documented under their full paths (for example, `target_configuration.http.agentcore_runtime.schema.source.inline_payload` Block and `target_configuration.http.agentcore_runtime.schema.source.s3` Block).
  required final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'source':
          pulumi.Input.mapInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeObjectInput(
        map['source'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchemaSource
            .fromMap,
      ),
    );
  }
}
