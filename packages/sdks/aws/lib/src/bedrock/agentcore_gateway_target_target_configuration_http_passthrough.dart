// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_passthrough_schema.dart';
import 'agentcore_gateway_target_target_configuration_http_passthrough_stickiness_configuration.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttpPassthrough({
  /// HTTPS endpoint that the gateway forwards requests to for this passthrough target. Must start with `https://`.
  required final pulumi.Input<String> endpoint,

  /// Application protocol the passthrough target implements. Valid values: `MCP`, `A2A`, `INFERENCE`, `CUSTOM`.
  required final pulumi.Input<String> protocolType,

  /// API schema configuration that defines the structure of the passthrough target's API. See `schema` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchema?
  >?
  schema,

  /// Controls precedence when a client request supplies a query parameter whose name matches a configured static query parameter. Valid values: `CLIENT_OVERRIDE`, `STATIC_OVERRIDE`.
  final pulumi.Input<String?>? staticQueryParameterConflictResolution,

  /// Map of static query parameters that the gateway always appends to the outbound URL when forwarding requests to the target.
  final pulumi.Input<Map<String, String>?>? staticQueryParameters,

  /// Session stickiness configuration routing requests within the same session to the same target. See `stickinessConfiguration` below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpPassthroughStickinessConfiguration?
  >?
  stickinessConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'protocolType': protocolType,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'staticQueryParameterConflictResolution':
          ?staticQueryParameterConflictResolution,
      'staticQueryParameters': ?staticQueryParameters,
      'stickinessConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthroughStickinessConfiguration,
            Map<String, dynamic>
          >(stickinessConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      protocolType: pulumi.decodeInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthroughSchema.fromMap,
      ),
      staticQueryParameterConflictResolution: pulumi.decodeOptionalInput(
        map['staticQueryParameterConflictResolution'],
        pulumi.decodeString,
      ),
      staticQueryParameters: pulumi.decodeOptionalInput(
        map['staticQueryParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stickinessConfiguration: pulumi.decodeOptionalObjectInput(
        map['stickinessConfiguration'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthroughStickinessConfiguration
            .fromMap,
      ),
    );
  }
}
