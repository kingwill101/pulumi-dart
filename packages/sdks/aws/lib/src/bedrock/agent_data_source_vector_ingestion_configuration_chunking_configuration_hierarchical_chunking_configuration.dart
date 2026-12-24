// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_vector_ingestion_configuration_chunking_configuration_hierarchical_chunking_configuration_level_configuration.dart';

class const AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfiguration({
  /// Token settings for each layer. Must contain two `levelConfiguration` blocks. See `levelConfiguration` Block for details.
  final pulumi.Input<
    List<
      AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfigurationLevelConfiguration
    >?
  >?
  levelConfigurations,

  /// Number of tokens to repeat across chunks in the same layer.
  required final pulumi.Input<int> overlapTokens,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'levelConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfigurationLevelConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            levelConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfigurationLevelConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'overlapTokens': overlapTokens,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      levelConfigurations: pulumi.decodeOptionalInput(
        map['levelConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentDataSourceVectorIngestionConfigurationChunkingConfigurationHierarchicalChunkingConfigurationLevelConfiguration
              .fromMap,
        ),
      ),
      overlapTokens: pulumi.decodeInput(map['overlapTokens'], pulumi.decodeInt),
    );
  }
}
