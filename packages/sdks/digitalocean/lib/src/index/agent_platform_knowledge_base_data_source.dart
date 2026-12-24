// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_knowledge_base_data_source_file_upload_data_source.dart';
import 'agent_platform_knowledge_base_data_source_last_indexing_job.dart';
import 'agent_platform_knowledge_base_data_source_spaces_data_source.dart';
import 'agent_platform_knowledge_base_data_source_web_crawler_data_source.dart';

class const AgentPlatformKnowledgeBaseDataSource({
  /// Created At timestamp for the Knowledge Base
  final pulumi.Input<String?>? createdAt,

  /// File upload data source configuration
  final pulumi.Input<
    List<AgentPlatformKnowledgeBaseDataSourceFileUploadDataSource>?
  >?
  fileUploadDataSources,

  /// Last indexing job for the data source
  final pulumi.Input<
    List<AgentPlatformKnowledgeBaseDataSourceLastIndexingJob>?
  >?
  lastIndexingJobs,

  /// Spaces data source configuration
  final pulumi.Input<
    List<AgentPlatformKnowledgeBaseDataSourceSpacesDataSource>?
  >?
  spacesDataSources,

  /// Timestamp when the Knowledge Base was updated
  final pulumi.Input<String?>? updatedAt,

  /// UUID of the Knowledge Base
  final pulumi.Input<String?>? uuid,

  /// Web crawler data source configuration
  final pulumi.Input<
    List<AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource>?
  >?
  webCrawlerDataSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'fileUploadDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformKnowledgeBaseDataSourceFileUploadDataSource>,
            List<Map<String, dynamic>>
          >(
            fileUploadDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseDataSourceFileUploadDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastIndexingJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformKnowledgeBaseDataSourceLastIndexingJob>,
            List<Map<String, dynamic>>
          >(
            lastIndexingJobs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseDataSourceLastIndexingJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spacesDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformKnowledgeBaseDataSourceSpacesDataSource>,
            List<Map<String, dynamic>>
          >(
            spacesDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseDataSourceSpacesDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
      'webCrawlerDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource>,
            List<Map<String, dynamic>>
          >(
            webCrawlerDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      fileUploadDataSources: pulumi.decodeOptionalInput(
        map['fileUploadDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSourceFileUploadDataSource.fromMap,
        ),
      ),
      lastIndexingJobs: pulumi.decodeOptionalInput(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSourceLastIndexingJob.fromMap,
        ),
      ),
      spacesDataSources: pulumi.decodeOptionalInput(
        map['spacesDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSourceSpacesDataSource.fromMap,
        ),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      webCrawlerDataSources: pulumi.decodeOptionalInput(
        map['webCrawlerDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformKnowledgeBaseDataSourceWebCrawlerDataSource.fromMap,
        ),
      ),
    );
  }
}
