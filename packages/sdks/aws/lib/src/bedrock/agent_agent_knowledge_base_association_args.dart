// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_agent_knowledge_base_association_timeouts.dart';

/// {@template pulumi_bedrock_agent_agent_knowledge_base_association_agent_agent_knowledge_base_association_args_doc}
/// The set of arguments for AgentAgentKnowledgeBaseAssociation.
/// {@endtemplate}
/// {@macro pulumi_bedrock_agent_agent_knowledge_base_association_agent_agent_knowledge_base_association_args_doc}
class const AgentAgentKnowledgeBaseAssociationArgs({
  /// Unique identifier of the agent with which you want to associate the knowledge base.
  required final pulumi.Input<String> agentId,

  /// Version of the agent with which you want to associate the knowledge base. Valid values: `DRAFT`. Defaults to `DRAFT`.
  final pulumi.Input<String?>? agentVersion,

  /// Description of what the agent should use the knowledge base for.
  required final pulumi.Input<String> description,

  /// Unique identifier of the knowledge base to associate with the agent.
  required final pulumi.Input<String> knowledgeBaseId,

  /// Whether to use the knowledge base when sending an [InvokeAgent](https://docs.aws.amazon.com/bedrock/latest/APIReference/API_agent-runtime_InvokeAgent.html) request. Valid values: `ENABLED`, `DISABLED`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> knowledgeBaseState,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<AgentAgentKnowledgeBaseAssociationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentId': agentId,
      'agentVersion': ?agentVersion,
      'description': description,
      'knowledgeBaseId': knowledgeBaseId,
      'knowledgeBaseState': knowledgeBaseState,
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
      agentId: pulumi.decodeInput(map['agentId'], pulumi.decodeString),
      agentVersion: pulumi.decodeOptionalInput(
        map['agentVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      knowledgeBaseState: pulumi.decodeInput(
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
