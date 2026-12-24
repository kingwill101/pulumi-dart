// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_knowledge_base_association_timeouts.dart';

/// Input properties used for looking up and filtering AgentAgentKnowledgeBaseAssociation resources.
class const AgentAgentKnowledgeBaseAssociationState({
  /// Unique identifier of the agent with which you want to associate the knowledge base.
  final pulumi.Input<String?>? agentId,

  /// Version of the agent with which you want to associate the knowledge base. Valid values: `DRAFT`. Defaults to `DRAFT`.
  final pulumi.Input<String?>? agentVersion,

  /// Description of what the agent should use the knowledge base for.
  final pulumi.Input<String?>? description,

  /// Unique identifier of the knowledge base to associate with the agent.
  final pulumi.Input<String?>? knowledgeBaseId,

  /// Whether to use the knowledge base when sending an [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html) request. Valid values: `ENABLED`, `DISABLED`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? knowledgeBaseState,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AgentAgentKnowledgeBaseAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': ?agentId,
      'agentVersion': ?agentVersion,
      'description': ?description,
      'knowledgeBaseId': ?knowledgeBaseId,
      'knowledgeBaseState': ?knowledgeBaseState,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AgentAgentKnowledgeBaseAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentId: pulumi.decodeOptionalInput(map['agentId'], pulumi.decodeString),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      knowledgeBaseId: pulumi.decodeOptionalInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      knowledgeBaseState: pulumi.decodeOptionalInput(
        map['knowledgeBaseState'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AgentAgentKnowledgeBaseAssociationTimeouts.fromMap,
      ),
    );
  }
}
