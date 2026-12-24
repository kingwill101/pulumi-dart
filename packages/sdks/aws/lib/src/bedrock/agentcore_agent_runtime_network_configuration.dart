// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_agent_runtime_network_configuration_network_mode_config.dart';

class const AgentcoreAgentRuntimeNetworkConfiguration({
  /// Network mode for the agent runtime. Valid values: `PUBLIC`, `VPC`.
  required final pulumi.Input<String> networkMode,

  /// Network mode configuration. See `networkModeConfig` below.
  final pulumi.Input<
    AgentcoreAgentRuntimeNetworkConfigurationNetworkModeConfig?
  >?
  networkModeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMode': networkMode,
      'networkModeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreAgentRuntimeNetworkConfigurationNetworkModeConfig,
            Map<String, dynamic>
          >(networkModeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMode: pulumi.decodeInput(map['networkMode'], pulumi.decodeString),
      networkModeConfig: pulumi.decodeOptionalObjectInput(
        map['networkModeConfig'],
        AgentcoreAgentRuntimeNetworkConfigurationNetworkModeConfig.fromMap,
      ),
    );
  }
}
