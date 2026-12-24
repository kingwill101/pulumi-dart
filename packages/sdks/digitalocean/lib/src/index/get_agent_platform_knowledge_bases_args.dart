// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_knowledge_bases_filter.dart';
import 'get_agent_platform_knowledge_bases_sort.dart';

/// {@template pulumi_index_get_agent_platform_knowledge_bases_get_agent_platform_knowledge_bases_args_doc}
/// Arguments for getAgentPlatformKnowledgeBases.
/// {@endtemplate}
/// {@macro pulumi_index_get_agent_platform_knowledge_bases_get_agent_platform_knowledge_bases_args_doc}
class const GetAgentPlatformKnowledgeBasesArgs({
  final pulumi.Input<List<GetAgentPlatformKnowledgeBasesFilter>?>? filters,
  final pulumi.Input<List<GetAgentPlatformKnowledgeBasesSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformKnowledgeBasesFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformKnowledgeBasesFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAgentPlatformKnowledgeBasesSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformKnowledgeBasesSort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBasesFilter.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformKnowledgeBasesSort.fromMap,
        ),
      ),
    );
  }
}
