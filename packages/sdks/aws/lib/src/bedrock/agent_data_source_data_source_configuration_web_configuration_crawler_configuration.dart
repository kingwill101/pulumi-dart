// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_web_configuration_crawler_configuration_crawler_limits.dart';

class const AgentDataSourceDataSourceConfigurationWebConfigurationCrawlerConfiguration({
  /// Configuration of crawl limits for the web URLs. See `crawlerLimits` Block for details.
  final pulumi.Input<
    AgentDataSourceDataSourceConfigurationWebConfigurationCrawlerConfigurationCrawlerLimits?
  >?
  crawlerLimits,

  /// List of one or more exclusion regular expression patterns to exclude URLs that match the pattern.
  final pulumi.Input<List<String>?>? exclusionFilters,

  /// List of one or more inclusion regular expression patterns to include URLs that match the pattern.
  final pulumi.Input<List<String>?>? inclusionFilters,

  /// Scope of what is crawled for your URLs.
  final pulumi.Input<String?>? scope,

  /// Custom suffix appended to the `bedrockbot_UUID` user agent header that the crawler uses when it accesses a web server. Must be between 15 and 40 characters.
  final pulumi.Input<String?>? userAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlerLimits':
          ?pulumi.Input.mapOptionalInputValue<
            AgentDataSourceDataSourceConfigurationWebConfigurationCrawlerConfigurationCrawlerLimits,
            Map<String, dynamic>
          >(crawlerLimits, (value) => value.toMap()),
      'exclusionFilters': ?exclusionFilters,
      'inclusionFilters': ?inclusionFilters,
      'scope': ?scope,
      'userAgent': ?userAgent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerLimits: pulumi.decodeOptionalObjectInput(
        map['crawlerLimits'],
        AgentDataSourceDataSourceConfigurationWebConfigurationCrawlerConfigurationCrawlerLimits
            .fromMap,
      ),
      exclusionFilters: pulumi.decodeOptionalInput(
        map['exclusionFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inclusionFilters: pulumi.decodeOptionalInput(
        map['inclusionFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      userAgent: pulumi.decodeOptionalInput(
        map['userAgent'],
        pulumi.decodeString,
      ),
    );
  }
}
