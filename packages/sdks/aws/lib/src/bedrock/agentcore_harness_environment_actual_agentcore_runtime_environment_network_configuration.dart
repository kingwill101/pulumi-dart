// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_actual_agentcore_runtime_environment_network_configuration_network_mode_config.dart';

class const AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfiguration({
  /// Network mode.
  required final pulumi.Input<String> networkMode,

  /// VPC configuration. See `environment_actual.agentcore_runtime_environment.network_configuration.network_mode_config` Block below.
  required final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
    >
  >
  networkModeConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkMode': networkMode,
      'networkModeConfigs':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
            >,
            List<Map<String, dynamic>>
          >(
            networkModeConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkMode: pulumi.decodeInput(map['networkMode'], pulumi.decodeString),
      networkModeConfigs: pulumi.decodeInput(
        map['networkModeConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfigurationNetworkModeConfig
              .fromMap,
        ),
      ),
    );
  }
}
