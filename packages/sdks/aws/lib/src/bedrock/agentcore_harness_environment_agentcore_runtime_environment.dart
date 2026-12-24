// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_agentcore_runtime_environment_filesystem_configuration.dart';
import 'agentcore_harness_environment_agentcore_runtime_environment_lifecycle_configuration.dart';
import 'agentcore_harness_environment_agentcore_runtime_environment_network_configuration.dart';

class const AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironment({
  /// ARN of the agent runtime the service provisions for the harness.
  final pulumi.Input<String?>? agentRuntimeArn,

  /// ID of the agent runtime the service provisions for the harness.
  final pulumi.Input<String?>? agentRuntimeId,

  /// Name of the agent runtime the service derives for the harness.
  final pulumi.Input<String?>? agentRuntimeName,

  /// Filesystem configurations. See `environment_actual.agentcore_runtime_environment.filesystem_configuration` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfiguration
    >?
  >?
  filesystemConfigurations,

  /// Lifecycle configuration. See `environment_actual.agentcore_runtime_environment.lifecycle_configuration` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentLifecycleConfiguration
    >?
  >?
  lifecycleConfigurations,

  /// Network configuration. See `environment_actual.agentcore_runtime_environment.network_configuration` Block below.
  final pulumi.Input<
    List<
      AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfiguration
    >?
  >?
  networkConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentRuntimeArn': ?agentRuntimeArn,
      'agentRuntimeId': ?agentRuntimeId,
      'agentRuntimeName': ?agentRuntimeName,
      'filesystemConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            filesystemConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentLifecycleConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            lifecycleConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentLifecycleConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            networkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentRuntimeArn: pulumi.decodeOptionalInput(
        map['agentRuntimeArn'],
        pulumi.decodeString,
      ),
      agentRuntimeId: pulumi.decodeOptionalInput(
        map['agentRuntimeId'],
        pulumi.decodeString,
      ),
      agentRuntimeName: pulumi.decodeOptionalInput(
        map['agentRuntimeName'],
        pulumi.decodeString,
      ),
      filesystemConfigurations: pulumi.decodeOptionalInput(
        map['filesystemConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentFilesystemConfiguration
              .fromMap,
        ),
      ),
      lifecycleConfigurations: pulumi.decodeOptionalInput(
        map['lifecycleConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentLifecycleConfiguration
              .fromMap,
        ),
      ),
      networkConfigurations: pulumi.decodeOptionalInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironmentNetworkConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
