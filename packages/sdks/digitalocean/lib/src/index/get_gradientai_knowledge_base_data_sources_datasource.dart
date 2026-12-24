// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gradientai_knowledge_base_data_sources_datasource_file_upload_data_source.dart';
import 'get_gradientai_knowledge_base_data_sources_datasource_last_indexing_job.dart';
import 'get_gradientai_knowledge_base_data_sources_datasource_spaces_data_source.dart';
import 'get_gradientai_knowledge_base_data_sources_datasource_web_crawler_data_source.dart';

class const GetGradientaiKnowledgeBaseDataSourcesDatasource({
  /// Created At timestamp for the Knowledge Base
  required final pulumi.Input<String> createdAt,

  /// File upload data source configuration
  final pulumi.Input<
    List<GetGradientaiKnowledgeBaseDataSourcesDatasourceFileUploadDataSource>?
  >?
  fileUploadDataSources,

  /// Last indexing job for the data source
  final pulumi.Input<
    List<GetGradientaiKnowledgeBaseDataSourcesDatasourceLastIndexingJob>?
  >?
  lastIndexingJobs,

  /// Spaces data source configuration
  final pulumi.Input<
    List<GetGradientaiKnowledgeBaseDataSourcesDatasourceSpacesDataSource>?
  >?
  spacesDataSources,

  /// Timestamp when the Knowledge Base was updated
  required final pulumi.Input<String> updatedAt,

  /// UUID of the Knowledge Base
  final pulumi.Input<String?>? uuid,

  /// Web crawler data source configuration
  final pulumi.Input<
    List<GetGradientaiKnowledgeBaseDataSourcesDatasourceWebCrawlerDataSource>?
  >?
  webCrawlerDataSources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'fileUploadDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetGradientaiKnowledgeBaseDataSourcesDatasourceFileUploadDataSource
            >,
            List<Map<String, dynamic>>
          >(
            fileUploadDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiKnowledgeBaseDataSourcesDatasourceFileUploadDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastIndexingJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetGradientaiKnowledgeBaseDataSourcesDatasourceLastIndexingJob
            >,
            List<Map<String, dynamic>>
          >(
            lastIndexingJobs,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiKnowledgeBaseDataSourcesDatasourceLastIndexingJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spacesDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetGradientaiKnowledgeBaseDataSourcesDatasourceSpacesDataSource
            >,
            List<Map<String, dynamic>>
          >(
            spacesDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiKnowledgeBaseDataSourcesDatasourceSpacesDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updatedAt': updatedAt,
      'uuid': ?uuid,
      'webCrawlerDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GetGradientaiKnowledgeBaseDataSourcesDatasourceWebCrawlerDataSource
            >,
            List<Map<String, dynamic>>
          >(
            webCrawlerDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  GetGradientaiKnowledgeBaseDataSourcesDatasourceWebCrawlerDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      fileUploadDataSources: pulumi.decodeOptionalInput(
        map['fileUploadDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBaseDataSourcesDatasourceFileUploadDataSource
              .fromMap,
        ),
      ),
      lastIndexingJobs: pulumi.decodeOptionalInput(
        map['lastIndexingJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBaseDataSourcesDatasourceLastIndexingJob
              .fromMap,
        ),
      ),
      spacesDataSources: pulumi.decodeOptionalInput(
        map['spacesDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBaseDataSourcesDatasourceSpacesDataSource
              .fromMap,
        ),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
      webCrawlerDataSources: pulumi.decodeOptionalInput(
        map['webCrawlerDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGradientaiKnowledgeBaseDataSourcesDatasourceWebCrawlerDataSource
              .fromMap,
        ),
      ),
    );
  }
}
