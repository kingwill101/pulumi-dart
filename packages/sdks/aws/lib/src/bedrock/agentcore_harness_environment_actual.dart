// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_environment_actual_agentcore_runtime_environment.dart';

class const AgentcoreHarnessEnvironmentActual({
  /// AgentCore runtime environment configuration. See `environment_actual.agentcore_runtime_environment` Block below.
  required final pulumi.Input<
    List<AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironment>
  >
  agentcoreRuntimeEnvironments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreRuntimeEnvironments':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironment>,
            List<Map<String, dynamic>>
          >(
            agentcoreRuntimeEnvironments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreRuntimeEnvironments: pulumi.decodeInput(
        map['agentcoreRuntimeEnvironments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessEnvironmentActualAgentcoreRuntimeEnvironment.fromMap,
        ),
      ),
    );
  }
}
