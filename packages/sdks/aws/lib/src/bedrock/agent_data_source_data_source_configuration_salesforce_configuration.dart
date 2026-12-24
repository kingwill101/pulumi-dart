// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_salesforce_configuration_crawler_configuration.dart';
import 'agent_data_source_data_source_configuration_salesforce_configuration_source_configuration.dart';

class const AgentDataSourceDataSourceConfigurationSalesforceConfiguration({
  /// Configuration for Salesforce content. See `data_source_configuration.salesforce_configuration.crawler_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationSalesforceConfigurationCrawlerConfiguration?
  >?
  crawlerConfiguration,

  /// Endpoint information to connect to your Salesforce data source. See `data_source_configuration.salesforce_configuration.source_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationSalesforceConfigurationSourceConfiguration?
  >?
  sourceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationSalesforceConfigurationCrawlerConfiguration,
            Map<String, dynamic>
          >(crawlerConfiguration, (value) => value.toMap()),
      'sourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationSalesforceConfigurationSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerConfiguration: pulumi.decodeOptionalObjectInput(
        map['crawlerConfiguration'],
        AgentDataSourceDataSourceConfigurationSalesforceConfigurationCrawlerConfiguration
            .fromMap,
      ),
      sourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceConfiguration'],
        AgentDataSourceDataSourceConfigurationSalesforceConfigurationSourceConfiguration
            .fromMap,
      ),
    );
  }
}
