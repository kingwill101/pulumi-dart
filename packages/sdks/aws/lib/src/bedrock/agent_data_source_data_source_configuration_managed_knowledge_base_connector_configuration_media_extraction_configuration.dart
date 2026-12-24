// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_media_extraction_configuration_audio_extraction_configuration.dart';
import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_media_extraction_configuration_image_extraction_configuration.dart';
import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_media_extraction_configuration_video_extraction_configuration.dart';

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfiguration({
  /// Configuration for extracting audio content. See `audioExtractionConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationAudioExtractionConfiguration?
  >?
  audioExtractionConfiguration,

  /// Configuration for extracting image content. See `imageExtractionConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationImageExtractionConfiguration?
  >?
  imageExtractionConfiguration,

  /// Configuration for extracting video content. See `videoExtractionConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationVideoExtractionConfiguration?
  >?
  videoExtractionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioExtractionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationAudioExtractionConfiguration,
            Map<String, dynamic>
          >(audioExtractionConfiguration, (value) => value.toMap()),
      'imageExtractionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationImageExtractionConfiguration,
            Map<String, dynamic>
          >(imageExtractionConfiguration, (value) => value.toMap()),
      'videoExtractionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationVideoExtractionConfiguration,
            Map<String, dynamic>
          >(videoExtractionConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioExtractionConfiguration: pulumi.decodeOptionalObjectInput(
        map['audioExtractionConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationAudioExtractionConfiguration
            .fromMap,
      ),
      imageExtractionConfiguration: pulumi.decodeOptionalObjectInput(
        map['imageExtractionConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationImageExtractionConfiguration
            .fromMap,
      ),
      videoExtractionConfiguration: pulumi.decodeOptionalObjectInput(
        map['videoExtractionConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfigurationVideoExtractionConfiguration
            .fromMap,
      ),
    );
  }
}
