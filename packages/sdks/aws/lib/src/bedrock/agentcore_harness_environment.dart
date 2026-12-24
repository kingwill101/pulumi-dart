// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_agentcore_runtime_environment.dart';

class const AgentcoreHarnessEnvironment({
  /// AgentCore runtime environment configuration. See `environment.agentcore_runtime_environment` Block below.
  final pulumi.Input<
    List<AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironment>?
  >?
  agentcoreRuntimeEnvironments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreRuntimeEnvironments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironment>,
            List<Map<String, dynamic>>
          >(
            agentcoreRuntimeEnvironments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreRuntimeEnvironments: pulumi.decodeOptionalInput(
        map['agentcoreRuntimeEnvironments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentAgentcoreRuntimeEnvironment.fromMap,
        ),
      ),
    );
  }
}
