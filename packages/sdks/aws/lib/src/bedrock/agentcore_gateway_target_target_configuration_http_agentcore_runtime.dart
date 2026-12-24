// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_agentcore_runtime_schema.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntime({
  /// ARN of the AgentCore Runtime agent that the gateway routes requests to.
  required final pulumi.Input<String> arn,

  /// Runtime qualifier identifying a specific endpoint version. Defaults to `DEFAULT` when not set.
  final pulumi.Input<String?>? qualifier,

  /// API schema configuration that defines the structure of the runtime target's API. See `schema` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchema?
  >?
  schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'qualifier': ?qualifier,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntimeSchema
            .fromMap,
      ),
    );
  }
}
