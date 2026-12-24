// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_actual_agentcore_runtime_environment_filesystem_configuration.dart';
import 'agentcore_harness_environment_actual_agentcore_runtime_environment_lifecycle_configuration.dart';
import 'agentcore_harness_environment_actual_agentcore_runtime_environment_network_configuration.dart';

class const AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironment({
  /// ARN of the agent runtime the service provisions for the harness.
  required final pulumi.Input<String> agentRuntimeArn,

  /// ID of the agent runtime the service provisions for the harness.
  required final pulumi.Input<String> agentRuntimeId,

  /// Name of the agent runtime the service derives for the harness.
  required final pulumi.Input<String> agentRuntimeName,

  /// Filesystem configurations. See `environment_actual.agentcore_runtime_environment.filesystem_configuration` Block below.
  required final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentFilesystemConfiguration
    >
  >
  filesystemConfigurations,

  /// Lifecycle configuration. See `environment_actual.agentcore_runtime_environment.lifecycle_configuration` Block below.
  required final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentLifecycleConfiguration
    >
  >
  lifecycleConfigurations,

  /// Network configuration. See `environment_actual.agentcore_runtime_environment.network_configuration` Block below.
  required final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfiguration
    >
  >
  networkConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentRuntimeArn': agentRuntimeArn,
      'agentRuntimeId': agentRuntimeId,
      'agentRuntimeName': agentRuntimeName,
      'filesystemConfigurations':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentFilesystemConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            filesystemConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentFilesystemConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfigurations':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentLifecycleConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            lifecycleConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentLifecycleConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkConfigurations':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            networkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentRuntimeArn: pulumi.decodeInput(
        map['agentRuntimeArn'],
        pulumi.decodeString,
      ),
      agentRuntimeId: pulumi.decodeInput(
        map['agentRuntimeId'],
        pulumi.decodeString,
      ),
      agentRuntimeName: pulumi.decodeInput(
        map['agentRuntimeName'],
        pulumi.decodeString,
      ),
      filesystemConfigurations: pulumi.decodeInput(
        map['filesystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentFilesystemConfiguration
              .fromMap,
        ),
      ),
      lifecycleConfigurations: pulumi.decodeInput(
        map['lifecycleConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentLifecycleConfiguration
              .fromMap,
        ),
      ),
      networkConfigurations: pulumi.decodeInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironmentNetworkConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
