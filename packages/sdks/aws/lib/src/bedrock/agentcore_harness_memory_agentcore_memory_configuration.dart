// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_memory_agentcore_memory_configuration_retrieval_config.dart';

class const AgentcoreHarnessMemoryAgentcoreMemoryConfiguration({
  /// Actor ID for memory sessions.
  final pulumi.Input<String?>? actorId,

  /// ARN of the managed memory resource.
  required final pulumi.Input<String> arn,

  /// Number of messages to retrieve from memory.
  final pulumi.Input<int?>? messagesCount,

  /// Retrieval configuration parameters. See `memory_actual.agentcore_memory_configuration.retrieval_config` Block below.
  final pulumi.Input<
    AgentcoreHarnessMemoryAgentcoreMemoryConfigurationRetrievalConfig?
  >?
  retrievalConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorId': ?actorId,
      'arn': arn,
      'messagesCount': ?messagesCount,
      'retrievalConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreHarnessMemoryAgentcoreMemoryConfigurationRetrievalConfig,
            Map<String, dynamic>
          >(retrievalConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorId: pulumi.decodeOptionalInput(map['actorId'], pulumi.decodeString),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      messagesCount: pulumi.decodeOptionalInput(
        map['messagesCount'],
        pulumi.decodeInt,
      ),
      retrievalConfig: pulumi.decodeOptionalObjectInput(
        map['retrievalConfig'],
        AgentcoreHarnessMemoryAgentcoreMemoryConfigurationRetrievalConfig
            .fromMap,
      ),
    );
  }
}
