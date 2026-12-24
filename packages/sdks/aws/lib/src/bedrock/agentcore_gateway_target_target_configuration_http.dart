// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_target_target_configuration_http_agentcore_runtime.dart';
import 'agentcore_gateway_target_target_configuration_http_passthrough.dart';

class const AgentcoreGatewayTargetTargetConfigurationHttp({
  /// AgentCore Runtime target configuration. See `agentcoreRuntime` Block below.
  final pulumi.Input<
    AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntime?
  >?
  agentcoreRuntime,

  /// Passthrough target configuration that forwards requests to an external HTTPS endpoint. See `passthrough` Block below.
  ///
  /// &gt; **Note:** HTTP targets can only be attached to gateways that do not have a `protocolType` set. They are not supported on MCP-protocol gateways.
  final pulumi.Input<AgentcoreGatewayTargetTargetConfigurationHttpPassthrough?>?
  passthrough,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntime,
            Map<String, dynamic>
          >(agentcoreRuntime, (value) => value.toMap()),
      'passthrough':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreGatewayTargetTargetConfigurationHttpPassthrough,
            Map<String, dynamic>
          >(passthrough, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreRuntime: pulumi.decodeOptionalObjectInput(
        map['agentcoreRuntime'],
        AgentcoreGatewayTargetTargetConfigurationHttpAgentcoreRuntime.fromMap,
      ),
      passthrough: pulumi.decodeOptionalObjectInput(
        map['passthrough'],
        AgentcoreGatewayTargetTargetConfigurationHttpPassthrough.fromMap,
      ),
    );
  }
}
