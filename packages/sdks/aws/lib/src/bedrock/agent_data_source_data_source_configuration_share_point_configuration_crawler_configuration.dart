// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_share_point_configuration_crawler_configuration_filter_configuration.dart';

class const AgentDataSourceDataSourceConfigurationSharePointConfigurationCrawlerConfiguration({
  /// Object configuration used to filter crawled content. See `data_source_configuration.share_point_configuration.crawler_configuration.filter_configuration` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationSharePointConfigurationCrawlerConfigurationFilterConfiguration?
  >?
  filterConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationSharePointConfigurationCrawlerConfigurationFilterConfiguration,
            Map<String, dynamic>
          >(filterConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterConfiguration: pulumi.decodeOptionalObjectInput(
        map['filterConfiguration'],
        AgentDataSourceDataSourceConfigurationSharePointConfigurationCrawlerConfigurationFilterConfiguration
            .fromMap,
      ),
    );
  }
}
