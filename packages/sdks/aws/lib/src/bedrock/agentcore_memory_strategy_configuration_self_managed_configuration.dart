// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_memory_strategy_configuration_self_managed_configuration_invocation_configuration.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions.dart';
import 'agentcore_memory_strategy_configuration_self_managed_configuration_trigger_conditions_actual.dart';

class const AgentcoreMemoryStrategyConfigurationSelfManagedConfiguration({
  /// Number of historical messages to include in processing context. Valid range: `0` to `50`. Defaults to `4`.
  final pulumi.Input<int?>? historicalContextWindowSize,

  /// Configuration used to invoke the self-managed memory processing pipeline. See `invocationConfiguration` Block below.
  required final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationInvocationConfiguration
  >
  invocationConfiguration,

  /// Conditions that trigger memory processing. See `triggerConditions` Block below. When omitted, the service supplies the documented defaults for all three trigger types.
  final pulumi.Input<
    AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditions?
  >?
  triggerConditions,

  /// Actual deployed trigger conditions.
  final pulumi.Input<
    List<
      AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActual
    >?
  >?
  triggerConditionsActuals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'historicalContextWindowSize': ?historicalContextWindowSize,
      'invocationConfiguration':
          pulumi.Input.mapInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationInvocationConfiguration,
            Map<String, dynamic>
          >(invocationConfiguration, (value) => value.toMap()),
      'triggerConditions':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditions,
            Map<String, dynamic>
          >(triggerConditions, (value) => value.toMap()),
      'triggerConditionsActuals':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActual
            >,
            List<Map<String, dynamic>>
          >(
            triggerConditionsActuals,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      historicalContextWindowSize: pulumi.decodeOptionalInput(
        map['historicalContextWindowSize'],
        pulumi.decodeInt,
      ),
      invocationConfiguration: pulumi.decodeObjectInput(
        map['invocationConfiguration'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationInvocationConfiguration
            .fromMap,
      ),
      triggerConditions: pulumi.decodeOptionalObjectInput(
        map['triggerConditions'],
        AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditions
            .fromMap,
      ),
      triggerConditionsActuals: pulumi.decodeOptionalInput(
        map['triggerConditionsActuals'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreMemoryStrategyConfigurationSelfManagedConfigurationTriggerConditionsActual
              .fromMap,
        ),
      ),
    );
  }
}
