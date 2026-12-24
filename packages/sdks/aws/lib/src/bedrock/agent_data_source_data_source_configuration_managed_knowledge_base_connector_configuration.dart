// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_deletion_protection_configuration.dart';
import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_media_extraction_configuration.dart';
import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration_sync_schedule.dart';

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfiguration({
  /// JSON-encoded string containing the connector-specific parameters. The structure depends on the connector type (S3, SharePoint, Google Drive, etc.). See [Managed Knowledge Base connector parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base-connectors.html) for details on each connector type.
  final pulumi.Input<String?>? connectorParameters,

  /// Configuration for deletion protection on the data source. See `deletionProtectionConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationDeletionProtectionConfiguration?
  >?
  deletionProtectionConfiguration,

  /// Configuration for extracting media content (images, audio, video) from documents. See `mediaExtractionConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfiguration?
  >?
  mediaExtractionConfiguration,

  /// Recurring schedule on which the connector automatically syncs this data source. See `syncSchedule` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationSyncSchedule?
  >?
  syncSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorParameters': ?connectorParameters,
      'deletionProtectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationDeletionProtectionConfiguration,
            Map<String, dynamic>
          >(deletionProtectionConfiguration, (value) => value.toMap()),
      'mediaExtractionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfiguration,
            Map<String, dynamic>
          >(mediaExtractionConfiguration, (value) => value.toMap()),
      'syncSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationSyncSchedule,
            Map<String, dynamic>
          >(syncSchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorParameters: pulumi.decodeOptionalInput(
        map['connectorParameters'],
        pulumi.decodeString,
      ),
      deletionProtectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['deletionProtectionConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationDeletionProtectionConfiguration
            .fromMap,
      ),
      mediaExtractionConfiguration: pulumi.decodeOptionalObjectInput(
        map['mediaExtractionConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationMediaExtractionConfiguration
            .fromMap,
      ),
      syncSchedule: pulumi.decodeOptionalObjectInput(
        map['syncSchedule'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationSyncSchedule
            .fromMap,
      ),
    );
  }
}
