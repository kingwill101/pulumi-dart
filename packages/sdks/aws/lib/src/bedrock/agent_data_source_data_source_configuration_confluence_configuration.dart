// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_confluence_configuration_crawler_configuration.dart';
import 'agent_data_source_data_source_configuration_confluence_configuration_source_configuration.dart';

class const AgentDataSourceDataSourceConfigurationConfluenceConfiguration({
  /// Configuration for Confluence content. See `data_source_configuration.confluence_configuration.crawler_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationConfluenceConfigurationCrawlerConfiguration?
  >?
  crawlerConfiguration,

  /// Endpoint information to connect to your Confluence data source. See `data_source_configuration.confluence_configuration.source_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationConfluenceConfigurationSourceConfiguration?
  >?
  sourceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationConfluenceConfigurationCrawlerConfiguration,
            Map<String, dynamic>
          >(crawlerConfiguration, (value) => value.toMap()),
      'sourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationConfluenceConfigurationSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerConfiguration: pulumi.decodeOptionalObjectInput(
        map['crawlerConfiguration'],
        AgentDataSourceDataSourceConfigurationConfluenceConfigurationCrawlerConfiguration
            .fromMap,
      ),
      sourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceConfiguration'],
        AgentDataSourceDataSourceConfigurationConfluenceConfigurationSourceConfiguration
            .fromMap,
      ),
    );
  }
}
