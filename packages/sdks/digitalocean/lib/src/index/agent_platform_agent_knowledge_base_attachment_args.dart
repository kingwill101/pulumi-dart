// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_agent_platform_agent_knowledge_base_attachment_agent_platform_agent_knowledge_base_attachment_args_doc}
/// The set of arguments for AgentPlatformAgentKnowledgeBaseAttachment.
/// {@endtemplate}
/// {@macro pulumi_index_agent_platform_agent_knowledge_base_attachment_agent_platform_agent_knowledge_base_attachment_args_doc}
class const AgentPlatformAgentKnowledgeBaseAttachmentArgs({
  /// A unique identifier for an agent.
  required final pulumi.Input<String> agentUuid,

  /// A unique identifier for a knowledge base.
  required final pulumi.Input<String> knowledgeBaseUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUuid': agentUuid,
      'knowledgeBaseUuid': knowledgeBaseUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUuid: pulumi.decodeInput(map['agentUuid'], pulumi.decodeString),
      knowledgeBaseUuid: pulumi.decodeInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
