// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_chunking_configuration_fixed_size_chunking_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_chunking_configuration_hierarchical_chunking_configuration.dart';
import 'agent_data_source_vector_ingestion_configuration_chunking_configuration_semantic_chunking_configuration.dart';

class const AgentDataSourceVectorIngestionConfigurationChunkingConfiguration({
  /// Option for chunking your source data. Valid values: `FIXED_SIZE`, `HIERARCHICAL`, `SEMANTIC`, `NONE`.
  required final pulumi.Input<String> chunkingStrategy,

  /// Configurations for when you choose fixed-size chunking. Requires `chunkingStrategy` as `FIXED_SIZE`. See `fixedSizeChunkingConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationChunkingConfigurationFixedSizeChunkingConfiguration?
  >?
  fixedSizeChunkingConfiguration,

  /// Configurations for when you choose hierarchical chunking. Requires `chunkingStrategy` as `HIERARCHICAL`. See `hierarchicalChunkingConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfiguration?
  >?
  hierarchicalChunkingConfiguration,

  /// Configurations for when you choose semantic chunking. Requires `chunkingStrategy` as `SEMANTIC`. See `semanticChunkingConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceVectorIngestionConfigurationChunkingConfigurationSemanticChunkingConfiguration?
  >?
  semanticChunkingConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chunkingStrategy': chunkingStrategy,
      'fixedSizeChunkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationChunkingConfigurationFixedSizeChunkingConfiguration,
            Map<String, dynamic>
          >(fixedSizeChunkingConfiguration, (value) => value.toMap()),
      'hierarchicalChunkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfiguration,
            Map<String, dynamic>
          >(hierarchicalChunkingConfiguration, (value) => value.toMap()),
      'semanticChunkingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceVectorIngestionConfigurationChunkingConfigurationSemanticChunkingConfiguration,
            Map<String, dynamic>
          >(semanticChunkingConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chunkingStrategy: pulumi.decodeInput(
        map['chunkingStrategy'],
        pulumi.decodeString,
      ),
      fixedSizeChunkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['fixedSizeChunkingConfiguration'],
        AgentDataSourceVectorIngestionConfigurationChunkingConfigurationFixedSizeChunkingConfiguration
            .fromMap,
      ),
      hierarchicalChunkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['hierarchicalChunkingConfiguration'],
        AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfiguration
            .fromMap,
      ),
      semanticChunkingConfiguration: pulumi.decodeOptionalObjectInput(
        map['semanticChunkingConfiguration'],
        AgentDataSourceVectorIngestionConfigurationChunkingConfigurationSemanticChunkingConfiguration
            .fromMap,
      ),
    );
  }
}
