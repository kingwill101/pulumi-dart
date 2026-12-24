// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_chunking_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_context_enrichment_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_custom_transformation_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_parsing_configuration.dart';

class const AgentDataSourceVectorIngestionConfiguration({
  /// Details about how to chunk the documents in the data source. A chunk refers to an excerpt from a data source that is returned when the knowledge base that it belongs to is queried. See `chunkingConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationChunkingConfiguration?
  >?
  chunkingConfiguration,

  /// Context enrichment configuration used to provide additional context to the RAG application. Required when the knowledge base uses Amazon Neptune Analytics (GraphRAG) storage. See `contextEnrichmentConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfiguration?
  >?
  contextEnrichmentConfiguration,

  /// Configuration for custom transformation of data source documents. See `customTransformationConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationCustomTransformationConfiguration?
  >?
  customTransformationConfiguration,

  /// Configuration for custom parsing of data source documents. See `parsingConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationParsingConfiguration?
  >?
  parsingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chunkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationChunkingConfiguration,
            Map<String, dynamic>
          >(chunkingConfiguration, (value) => value.toMap()),
      'contextEnrichmentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfiguration,
            Map<String, dynamic>
          >(contextEnrichmentConfiguration, (value) => value.toMap()),
      'customTransformationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationCustomTransformationConfiguration,
            Map<String, dynamic>
          >(customTransformationConfiguration, (value) => value.toMap()),
      'parsingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationParsingConfiguration,
            Map<String, dynamic>
          >(parsingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chunkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['chunkingConfiguration'],
        AgentDataSourceVectorIngestionConfigurationChunkingConfiguration
            .fromMap,
      ),
      contextEnrichmentConfiguration: pulumi.decodeOptionalObjectInput(
        map['contextEnrichmentConfiguration'],
        AgentDataSourceVectorIngestionConfigurationContextEnrichmentConfiguration
            .fromMap,
      ),
      customTransformationConfiguration: pulumi.decodeOptionalObjectInput(
        map['customTransformationConfiguration'],
        AgentDataSourceVectorIngestionConfigurationCustomTransformationConfiguration
            .fromMap,
      ),
      parsingConfiguration: pulumi.decodeOptionalObjectInput(
        map['parsingConfiguration'],
        AgentDataSourceVectorIngestionConfigurationParsingConfiguration.fromMap,
      ),
    );
  }
}
