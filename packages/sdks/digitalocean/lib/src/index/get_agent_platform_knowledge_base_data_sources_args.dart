// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_agent_platform_knowledge_base_data_sources_get_agent_platform_knowledge_base_data_sources_args_doc}
/// Arguments for getAgentPlatformKnowledgeBaseDataSources.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_knowledge_base_data_sources_get_agent_platform_knowledge_base_data_sources_args_doc}
class const GetAgentPlatformKnowledgeBaseDataSourcesArgs({
  required final pulumi.Input<String> knowledgeBaseUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'knowledgeBaseUuid': knowledgeBaseUuid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseUuid: pulumi.decodeInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
