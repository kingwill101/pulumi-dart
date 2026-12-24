// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_message_based_trigger.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_time_based_trigger.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_token_based_trigger.dart';

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditions({
  /// Message-based condition. See `configuration.self_managed_configuration.trigger_conditions.message_based_trigger` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsMessageBasedTrigger?
  >?
  messageBasedTrigger,

  /// Idle-time condition. See `configuration.self_managed_configuration.trigger_conditions.time_based_trigger` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTimeBasedTrigger?
  >?
  timeBasedTrigger,

  /// Token-based condition. See `configuration.self_managed_configuration.trigger_conditions.token_based_trigger` Block below.
  final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTokenBasedTrigger?
  >?
  tokenBasedTrigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageBasedTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsMessageBasedTrigger,
            Map<String, dynamic>
          >(messageBasedTrigger, (value) => value.toMap()),
      'timeBasedTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTimeBasedTrigger,
            Map<String, dynamic>
          >(timeBasedTrigger, (value) => value.toMap()),
      'tokenBasedTrigger':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTokenBasedTrigger,
            Map<String, dynamic>
          >(tokenBasedTrigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageBasedTrigger: pulumi.decodeOptionalObjectInput(
        map['messageBasedTrigger'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsMessageBasedTrigger
            .fromMap,
      ),
      timeBasedTrigger: pulumi.decodeOptionalObjectInput(
        map['timeBasedTrigger'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTimeBasedTrigger
            .fromMap,
      ),
      tokenBasedTrigger: pulumi.decodeOptionalObjectInput(
        map['tokenBasedTrigger'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsTokenBasedTrigger
            .fromMap,
      ),
    );
  }
}
