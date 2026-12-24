// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_confluence_configuration.dart';
import 'agent_data_source_data_source_configuration_managed_knowledge_base_connector_configuration.dart';
import 'agent_data_source_data_source_configuration_s3_configuration.dart';
import 'agent_data_source_data_source_configuration_salesforce_configuration.dart';
import 'agent_data_source_data_source_configuration_share_point_configuration.dart';
import 'agent_data_source_data_source_configuration_web_configuration.dart';

class const AgentDataSourceDataSourceConfiguration({
  /// Configuration details for the Confluence data source. See `data_source_configuration.confluence_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationConfluenceConfiguration?
  >?
  confluenceConfiguration,

  /// Configuration details for a Managed Knowledge Base connector data source. See `managedKnowledgeBaseConnectorConfiguration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfiguration?
  >?
  managedKnowledgeBaseConnectorConfiguration,

  /// Configuration details for the S3 object that contains the data source. See `s3Configuration` Block for details.
  final pulumi.Input<AgentDataSourceDataSourceConfigurationS3Configuration?>?
  s3Configuration,

  /// Configuration details for the Salesforce data source. See `data_source_configuration.salesforce_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationSalesforceConfiguration?
  >?
  salesforceConfiguration,

  /// Configuration details for the SharePoint data source. See `data_source_configuration.share_point_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationSharePointConfiguration?
  >?
  sharePointConfiguration,

  /// Type of storage for the data source. Valid values: `S3`, `WEB`, `CONFLUENCE`, `SALESFORCE`, `SHAREPOINT`, `CUSTOM`, `REDSHIFT_METADATA`, `MANAGED_KNOWLEDGE_BASE_CONNECTOR`.
  required final pulumi.Input<String> type,

  /// Configuration details for the web data source. See `data_source_configuration.web_configuration` Block for details.
  final pulumi.Input<AgentDataSourceDataSourceConfigurationWebConfiguration?>?
  webConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confluenceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationConfluenceConfiguration,
            Map<String, dynamic>
          >(confluenceConfiguration, (value) => value.toMap()),
      'managedKnowledgeBaseConnectorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfiguration,
            Map<String, dynamic>
          >(
            managedKnowledgeBaseConnectorConfiguration,
            (value) => value.toMap(),
          ),
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'salesforceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationSalesforceConfiguration,
            Map<String, dynamic>
          >(salesforceConfiguration, (value) => value.toMap()),
      'sharePointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationSharePointConfiguration,
            Map<String, dynamic>
          >(sharePointConfiguration, (value) => value.toMap()),
      'type': type,
      'webConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationWebConfiguration,
            Map<String, dynamic>
          >(webConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confluenceConfiguration: pulumi.decodeOptionalObjectInput(
        map['confluenceConfiguration'],
        AgentDataSourceDataSourceConfigurationConfluenceConfiguration.fromMap,
      ),
      managedKnowledgeBaseConnectorConfiguration: pulumi.decodeOptionalObjectInput(
        map['managedKnowledgeBaseConnectorConfiguration'],
        AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfiguration
            .fromMap,
      ),
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        AgentDataSourceDataSourceConfigurationS3Configuration.fromMap,
      ),
      salesforceConfiguration: pulumi.decodeOptionalObjectInput(
        map['salesforceConfiguration'],
        AgentDataSourceDataSourceConfigurationSalesforceConfiguration.fromMap,
      ),
      sharePointConfiguration: pulumi.decodeOptionalObjectInput(
        map['sharePointConfiguration'],
        AgentDataSourceDataSourceConfigurationSharePointConfiguration.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      webConfiguration: pulumi.decodeOptionalObjectInput(
        map['webConfiguration'],
        AgentDataSourceDataSourceConfigurationWebConfiguration.fromMap,
      ),
    );
  }
}
