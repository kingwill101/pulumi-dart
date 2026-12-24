// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_memory_actual_agentcore_memory_configuration_retrieval_config.dart';

class const AgentcoreHarnessMemoryActualAgentcoreMemoryConfiguration({
  /// Actor ID for memory sessions.
  required final pulumi.Input<String> actorId,

  /// ARN of the managed memory resource.
  required final pulumi.Input<String> arn,

  /// Number of messages to retrieve from memory.
  required final pulumi.Input<int> messagesCount,

  /// Retrieval configuration parameters. See `memory_actual.agentcore_memory_configuration.retrieval_config` Block below.
  required final pulumi.Input<
    List<
      AgentcoreHarnessMemoryActualAgentcoreMemoryConfigurationRetrievalConfig
    >
  >
  retrievalConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorId': actorId,
      'arn': arn,
      'messagesCount': messagesCount,
      'retrievalConfigs':
          pulumi.Input.mapInputValue<
            List<
              AgentcoreHarnessMemoryActualAgentcoreMemoryConfigurationRetrievalConfig
            >,
            List<Map<String, dynamic>>
          >(
            retrievalConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessMemoryActualAgentcoreMemoryConfigurationRetrievalConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorId: pulumi.decodeInput(map['actorId'], pulumi.decodeString),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      messagesCount: pulumi.decodeInput(map['messagesCount'], pulumi.decodeInt),
      retrievalConfigs: pulumi.decodeInput(
        map['retrievalConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessMemoryActualAgentcoreMemoryConfigurationRetrievalConfig
              .fromMap,
        ),
      ),
    );
  }
}
