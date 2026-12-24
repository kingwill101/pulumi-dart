// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AgentPlatformAgentKnowledgeBaseAttachment resources.
class const AgentPlatformAgentKnowledgeBaseAttachmentState({
  /// A unique identifier for an agent.
  final pulumi.Input<String?>? agentUuid,

  /// A unique identifier for a knowledge base.
  final pulumi.Input<String?>? knowledgeBaseUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentUuid': ?agentUuid,
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentUuid: pulumi.decodeOptionalInput(
        map['agentUuid'],
        pulumi.decodeString,
      ),
      knowledgeBaseUuid: pulumi.decodeOptionalInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
