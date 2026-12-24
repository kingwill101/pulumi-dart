// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_knowledge_bases_filter.dart';
import 'get_gradientai_knowledge_bases_knowledge_base.dart';
import 'get_gradientai_knowledge_bases_sort.dart';

/// Result data returned by getGradientaiKnowledgeBases.
class const GetGradientaiKnowledgeBasesResult({
  final List<GetGradientaiKnowledgeBasesFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetGradientaiKnowledgeBasesKnowledgeBase>? knowledgeBases,
  final List<GetGradientaiKnowledgeBasesSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBasesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'knowledgeBases': ?switch (knowledgeBases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBasesKnowledgeBase,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBasesSort,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBasesFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      knowledgeBases: pulumi.decodeOptional(
        map['knowledgeBases'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBasesKnowledgeBase.fromMap,
        ),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBasesSort.fromMap,
        ),
      ),
    );
  }
}
