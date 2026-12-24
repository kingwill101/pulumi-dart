// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_knowledge_base_data_source_spaces_data_source.dart';
import 'agent_platform_knowledge_base_data_source_web_crawler_data_source.dart';

/// Input properties used for looking up and filtering AgentPlatformKnowledgeBaseDataSource resources.
class const AgentPlatformKnowledgeBaseDataSourceState({
  /// UUID of the Knowledge Base
  final pulumi.Input<String?>? knowledgeBaseUuid,
  final pulumi.Input<AgentPlatformKnowledgeBaseDataSourceSpacesDataSource?>?
  spacesDataSource,
  final pulumi.Input<AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource?>?
  webCrawlerDataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'knowledgeBaseUuid': ?knowledgeBaseUuid,
      'spacesDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPlatformKnowledgeBaseDataSourceSpacesDataSource,
            Map<String, dynamic>
          >(spacesDataSource, (value) => value.toMap()),
      'webCrawlerDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource,
            Map<String, dynamic>
          >(webCrawlerDataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      knowledgeBaseUuid: pulumi.decodeOptionalInput(
        map['knowledgeBaseUuid'],
        pulumi.decodeString,
      ),
      spacesDataSource: pulumi.decodeOptionalObjectInput(
        map['spacesDataSource'],
        AgentPlatformKnowledgeBaseDataSourceSpacesDataSource.fromMap,
      ),
      webCrawlerDataSource: pulumi.decodeOptionalObjectInput(
        map['webCrawlerDataSource'],
        AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource.fromMap,
      ),
    );
  }
}
