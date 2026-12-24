// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gradientai_knowledge_base_data_source_spaces_data_source.dart';
import 'gradientai_knowledge_base_data_source_web_crawler_data_source.dart';

/// {@template pulumi_index_gradientai_knowledge_base_data_source_gradientai_knowledge_base_data_source_args_doc}
/// The set of arguments for GradientaiKnowledgeBaseDataSource.
/// {@endtemplate}
/// {@macro pulumi_index_gradientai_knowledge_base_data_source_gradientai_knowledge_base_data_source_args_doc}
class const GradientaiKnowledgeBaseDataSourceArgs({
  /// UUID of the Knowledge Base
  required final pulumi.Input<String> knowledgeBaseUuid,
  final pulumi.Input<GradientaiKnowledgeBaseDataSourceSpacesDataSource?>?
  spacesDataSource,
  final pulumi.Input<GradientaiKnowledgeBaseDataSourceWebCrawlerDataSource?>?
  webCrawlerDataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeBaseUuid': knowledgeBaseUuid,
      'spacesDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            GradientaiKnowledgeBaseDataSourceSpacesDataSource,
            Map<String, dynamic>
          >(spacesDataSource, (value) => value.toMap()),
      'webCrawlerDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            GradientaiKnowledgeBaseDataSourceWebCrawlerDataSource,
            Map<String, dynamic>
          >(webCrawlerDataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseUuid: pulumi.decodeInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      spacesDataSource: pulumi.decodeOptionalObjectInput(
        map['spacesDataSource'],
        GradientaiKnowledgeBaseDataSourceSpacesDataSource.fromMap,
      ),
      webCrawlerDataSource: pulumi.decodeOptionalObjectInput(
        map['webCrawlerDataSource'],
        GradientaiKnowledgeBaseDataSourceWebCrawlerDataSource.fromMap,
      ),
    );
  }
}
