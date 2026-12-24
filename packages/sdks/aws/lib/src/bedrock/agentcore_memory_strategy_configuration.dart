// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_configuration_consolidation.dart';
import 'agentcore_memory_strategy_configuration_extraction.dart';
import 'agentcore_memory_strategy_configuration_reflection.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration.dart';

class const AgentcoreMemoryStrategyConfiguration({
  /// Consolidation configuration for the memory strategy. See `consolidation` Block below. Cannot be used with `type` set to `SELF_MANAGED`. Once added, this block cannot be removed without recreating the resource.
  final pulumi.Input<AgentcoreMemoryStrategyConfigurationConsolidation?>?
  consolidation,

  /// Extraction configuration for the memory strategy. See `extraction` Block below. Cannot be used with `type` set to `SUMMARY_OVERRIDE` or `SELF_MANAGED`. Once added, this block cannot be removed without recreating the resource.
  final pulumi.Input<AgentcoreMemoryStrategyConfigurationExtraction?>?
  extraction,

  /// Reflection configuration for the memory strategy. See `reflection` Block below. Can only be used, and is required, with `type` set to `EPISODIC_OVERRIDE`. Once added, this block cannot be removed without recreating the resource.
  final pulumi.Input<AgentcoreMemoryStrategyConfigurationReflection?>?
  reflection,

  /// Self-managed processing configuration. Required when `type` is `SELF_MANAGED` and only valid for that type. See `selfManagedConfiguration` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfiguration?
  >?
  selfManagedConfiguration,

  /// Type of custom override. Valid values: `SEMANTIC_OVERRIDE`, `SUMMARY_OVERRIDE`, `USER_PREFERENCE_OVERRIDE`, `EPISODIC_OVERRIDE`, `SELF_MANAGED`. Changing this forces a new resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consolidation':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationConsolidation,
            Map<String, dynamic>
          >(consolidation, (value) => value.toMap()),
      'extraction':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationExtraction,
            Map<String, dynamic>
          >(extraction, (value) => value.toMap()),
      'reflection':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationReflection,
            Map<String, dynamic>
          >(reflection, (value) => value.toMap()),
      'selfManagedConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfiguration,
            Map<String, dynamic>
          >(selfManagedConfiguration, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consolidation: pulumi.decodeOptionalObjectInput(
        map['consolidation'],
        AgentcoreMemoryStrategyConfigurationConsolidation.fromMap,
      ),
      extraction: pulumi.decodeOptionalObjectInput(
        map['extraction'],
        AgentcoreMemoryStrategyConfigurationExtraction.fromMap,
      ),
      reflection: pulumi.decodeOptionalObjectInput(
        map['reflection'],
        AgentcoreMemoryStrategyConfigurationReflection.fromMap,
      ),
      selfManagedConfiguration: pulumi.decodeOptionalObjectInput(
        map['selfManagedConfiguration'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfiguration.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
