// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_knowledge_base_data_sources_datasource.dart';

/// Result data returned by getGradientaiKnowledgeBaseDataSources.
class const GetGradientaiKnowledgeBaseDataSourcesResult({
  final List<GetGradientaiKnowledgeBaseDataSourcesDatasource>? datasources,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? knowledgeBaseUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasources': ?switch (datasources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGradientaiKnowledgeBaseDataSourcesDatasource,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasources: pulumi.decodeOptional(
        map['datasources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBaseDataSourcesDatasource.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      knowledgeBaseUuid: pulumi.decodeOptional(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
    );
  }
}
