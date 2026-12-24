// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_actual_message_based_trigger.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_actual_time_based_trigger.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_actual_token_based_trigger.dart';

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActual({
  /// Message-based condition.
  required final pulumi.Input<
    List<
      AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualMessageBasedTrigger
    >
  >
  messageBasedTriggers,

  /// Idle-time condition.
  required final pulumi.Input<
    List<
      AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTimeBasedTrigger
    >
  >
  timeBasedTriggers,

  /// Token-based condition.
  required final pulumi.Input<
    List<
      AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTokenBasedTrigger
    >
  >
  tokenBasedTriggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageBasedTriggers':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualMessageBasedTrigger
            >,
            List<Map<String, dynamic>>
          >(
            messageBasedTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualMessageBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeBasedTriggers':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTimeBasedTrigger
            >,
            List<Map<String, dynamic>>
          >(
            timeBasedTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTimeBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenBasedTriggers':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTokenBasedTrigger
            >,
            List<Map<String, dynamic>>
          >(
            tokenBasedTriggers,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTokenBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageBasedTriggers: pulumi.decodeInput(
        map['messageBasedTriggers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualMessageBasedTrigger
              .fromMap,
        ),
      ),
      timeBasedTriggers: pulumi.decodeInput(
        map['timeBasedTriggers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTimeBasedTrigger
              .fromMap,
        ),
      ),
      tokenBasedTriggers: pulumi.decodeInput(
        map['tokenBasedTriggers'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActualTokenBasedTrigger
              .fromMap,
        ),
      ),
    );
  }
}
