// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_memory_actual_agentcore_memory_configuration.dart';
import 'agentcore_harness_memory_actual_managed_memory_configuration.dart';

class const AgentcoreHarnessMemoryActual({
  /// AgentCore memory configuration. See `memory_actual.agentcore_memory_configuration` Block below.
  required final pulumi.Input<
    List<AgentcoreHarnessMemoryActualAgentcoreMemoryConfiguration>
  >
  agentcoreMemoryConfigurations,

  /// Present when memory is explicitly disabled. See `memory_actual.disabled` Block below.
  required final pulumi.Input<List<Map<String, dynamic>>> disableds,

  /// Managed memory configuration. See `memory_actual.managed_memory_configuration` Block below.
  required final pulumi.Input<
    List<AgentcoreHarnessMemoryActualManagedMemoryConfiguration>
  >
  managedMemoryConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreMemoryConfigurations':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessMemoryActualAgentcoreMemoryConfiguration>,
            List<Map<String, dynamic>>
          >(
            agentcoreMemoryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessMemoryActualAgentcoreMemoryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableds': disableds,
      'managedMemoryConfigurations':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessMemoryActualManagedMemoryConfiguration>,
            List<Map<String, dynamic>>
          >(
            managedMemoryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessMemoryActualManagedMemoryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreMemoryConfigurations: pulumi.decodeInput(
        map['agentcoreMemoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessMemoryActualAgentcoreMemoryConfiguration.fromMap,
        ),
      ),
      disableds: pulumi.decodeInput(
        map['disableds'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      managedMemoryConfigurations: pulumi.decodeInput(
        map['managedMemoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessMemoryActualManagedMemoryConfiguration.fromMap,
        ),
      ),
    );
  }
}
