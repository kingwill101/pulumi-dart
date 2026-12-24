// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_memory_configuration_session_summary_configuration.dart';

class const AgentAgentMemoryConfiguration({
  /// Type of memory being stored by the agent. See [AWS API documentation](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent_MemoryConfiguration.html) for possible values.
  required final pulumi.Input<List<String>> enabledMemoryTypes,

  /// Configuration block for `SESSION_SUMMARY` memory type enabled for the agent. See `sessionSummaryConfiguration` Block for details.
  required final pulumi.Input<
    List<AgentAgentMemoryConfigurationSessionSummaryConfiguration>
  >
  sessionSummaryConfigurations,

  /// Number of days the agent is configured to retain the conversational context. Minimum value of 0, maximum value of 30.
  required final pulumi.Input<int> storageDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabledMemoryTypes': enabledMemoryTypes,
      'sessionSummaryConfigurations':
          pulumi.Input.mapInputValue<
            List<AgentAgentMemoryConfigurationSessionSummaryConfiguration>,
            List<Map<String, dynamic>>
          >(
            sessionSummaryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentAgentMemoryConfigurationSessionSummaryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageDays': storageDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabledMemoryTypes: pulumi.decodeInput(
        map['enabledMemoryTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionSummaryConfigurations: pulumi.decodeInput(
        map['sessionSummaryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentAgentMemoryConfigurationSessionSummaryConfiguration.fromMap,
        ),
      ),
      storageDays: pulumi.decodeInput(map['storageDays'], pulumi.decodeInt),
    );
  }
}
