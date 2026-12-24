// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_memory_agentcore_memory_configuration.dart';
import 'agentcore_harness_memory_managed_memory_configuration.dart';

class const AgentcoreHarnessMemory({
  /// AgentCore memory configuration. Use this to connect to an existing AgentCore memory resource. See `memory.agentcore_memory_configuration` Block below.
  final pulumi.Input<AgentcoreHarnessMemoryAgentcoreMemoryConfiguration?>?
  agentcoreMemoryConfiguration,

  /// Explicitly disable memory for this harness. See `memory.disabled` Block below.
  final pulumi.Input<Map<String, dynamic>?>? disabled,

  /// Managed memory configuration. Creates and manages a memory resource automatically. See `memory.managed_memory_configuration` Block below.
  final pulumi.Input<AgentcoreHarnessMemoryManagedMemoryConfiguration?>?
  managedMemoryConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentcoreMemoryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessMemoryAgentcoreMemoryConfiguration,
            Map<String, dynamic>
          >(agentcoreMemoryConfiguration, (value) => value.toMap()),
      'disabled': ?disabled,
      'managedMemoryConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessMemoryManagedMemoryConfiguration,
            Map<String, dynamic>
          >(managedMemoryConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentcoreMemoryConfiguration: pulumi.decodeOptionalObjectInput(
        map['agentcoreMemoryConfiguration'],
        AgentcoreHarnessMemoryAgentcoreMemoryConfiguration.fromMap,
      ),
      disabled: pulumi.decodeOptionalInput(
        map['disabled'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      managedMemoryConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedMemoryConfiguration'],
        AgentcoreHarnessMemoryManagedMemoryConfiguration.fromMap,
      ),
    );
  }
}
