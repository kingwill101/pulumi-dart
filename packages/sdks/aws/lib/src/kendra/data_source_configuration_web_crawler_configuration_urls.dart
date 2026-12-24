// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_configuration_web_crawler_configuration_urls_seed_url_configuration.dart';
import 'data_source_configuration_web_crawler_configuration_urls_site_maps_configuration.dart';

class const DataSourceConfigurationWebCrawlerConfigurationUrls({
  /// Block that specifies the configuration of the seed or starting point URLs of the websites you want to crawl. You can choose to crawl only the website host names, or the website host names with subdomains, or the website host names with subdomains and other domains that the webpages link to. You can list up to `100` seed URLs. Detailed below.
  final pulumi.Input<
    DataSourceConfigurationWebCrawlerConfigurationUrlsSeedUrlConfiguration?
  >?
  seedUrlConfiguration,

  /// Block that specifies the configuration of the sitemap URLs of the websites you want to crawl. Only URLs belonging to the same website host names are crawled. You can list up to `3` sitemap URLs. Detailed below.
  final pulumi.Input<
    DataSourceConfigurationWebCrawlerConfigurationUrlsSiteMapsConfiguration?
  >?
  siteMapsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'seedUrlConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationWebCrawlerConfigurationUrlsSeedUrlConfiguration,
            Map<String, dynamic>
          >(seedUrlConfiguration, (value) => value.toMap()),
      'siteMapsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationWebCrawlerConfigurationUrlsSiteMapsConfiguration,
            Map<String, dynamic>
          >(siteMapsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      seedUrlConfiguration: pulumi.decodeOptionalObjectInput(
        map['seedUrlConfiguration'],
        DataSourceConfigurationWebCrawlerConfigurationUrlsSeedUrlConfiguration
            .fromMap,
      ),
      siteMapsConfiguration: pulumi.decodeOptionalObjectInput(
        map['siteMapsConfiguration'],
        DataSourceConfigurationWebCrawlerConfigurationUrlsSiteMapsConfiguration
            .fromMap,
      ),
    );
  }
}
