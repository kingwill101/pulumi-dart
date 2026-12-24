// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_agent_versions_agent_version_summary_guardrail_configuration.dart';

class const GetAgentAgentVersionsAgentVersionSummary({
  /// Name of agent to which the version belongs.
  required final pulumi.Input<String> agentName,

  /// Status of the agent to which the version belongs.
  required final pulumi.Input<String> agentStatus,

  /// Version of the agent.
  required final pulumi.Input<String> agentVersion,

  /// Time at which the version was created.
  required final pulumi.Input<String> createdAt,

  /// Description of the version of the agent.
  required final pulumi.Input<String> description,

  /// Details about the guardrail associated with the agent. See `guardrailConfiguration` Block.
  final pulumi.Input<
    List<GetAgentAgentVersionsAgentVersionSummaryGuardrailConfiguration>?
  >?
  guardrailConfigurations,

  /// Time at which the version was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': agentName,
      'agentStatus': agentStatus,
      'agentVersion': agentVersion,
      'createdAt': createdAt,
      'description': description,
      'guardrailConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetAgentAgentVersionsAgentVersionSummaryGuardrailConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            guardrailConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentAgentVersionsAgentVersionSummaryGuardrailConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeInput(map['agentName'], pulumi.decodeString),
      agentStatus: pulumi.decodeInput(map['agentStatus'], pulumi.decodeString),
      agentVersion: pulumi.decodeInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      guardrailConfigurations: pulumi.decodeOptionalInput(
        map['guardrailConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentAgentVersionsAgentVersionSummaryGuardrailConfiguration
              .fromMap,
        ),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
