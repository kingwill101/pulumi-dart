// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_source_configuration_s3_configuration.dart';
import 'data_source_configuration_template_configuration.dart';
import 'data_source_configuration_web_crawler_configuration.dart';

class const DataSourceConfiguration({
  /// Configuration information to connect to an Amazon S3 bucket as your data source. Required when `type` is set to `S3`. Detailed below.
  final pulumi.Input<DataSourceConfigurationS3Configuration?>? s3Configuration,

  /// Configuration information required for Amazon Kendra Web Crawler. Required when `type` is set to `TEMPLATE`. Detailed below.
  final pulumi.Input<DataSourceConfigurationTemplateConfiguration?>?
  templateConfiguration,

  /// Configuration information required for Amazon Kendra Web Crawler. Required when `type` is set to `WEBCRAWLER`. Detailed below.
  final pulumi.Input<DataSourceConfigurationWebCrawlerConfiguration?>?
  webCrawlerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'templateConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationTemplateConfiguration,
            Map<String, dynamic>
          >(templateConfiguration, (value) => value.toMap()),
      'webCrawlerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataSourceConfigurationWebCrawlerConfiguration,
            Map<String, dynamic>
          >(webCrawlerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        DataSourceConfigurationS3Configuration.fromMap,
      ),
      templateConfiguration: pulumi.decodeOptionalObjectInput(
        map['templateConfiguration'],
        DataSourceConfigurationTemplateConfiguration.fromMap,
      ),
      webCrawlerConfiguration: pulumi.decodeOptionalObjectInput(
        map['webCrawlerConfiguration'],
        DataSourceConfigurationWebCrawlerConfiguration.fromMap,
      ),
    );
  }
}
