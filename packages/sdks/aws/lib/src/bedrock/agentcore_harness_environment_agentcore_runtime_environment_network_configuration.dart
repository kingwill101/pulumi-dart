// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_agentcore_runtime_environment_network_configuration_network_mode_config.dart';

class const AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfiguration({
  /// Network mode.
  required final pulumi.Input<String> networkMode,

  /// VPC configuration. See `environment_actual.agentcore_runtime_environment.network_configuration.network_mode_config` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
    >?
  >?
  networkModeConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMode': networkMode,
      'networkModeConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
            >,
            List<Map<String, dynamic>>
          >(
            networkModeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMode: pulumi.decodeInput(map['networkMode'], pulumi.decodeString),
      networkModeConfigs: pulumi.decodeOptionalInput(
        map['networkModeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
              .fromMap,
        ),
      ),
    );
  }
}
