// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_log_source_configuration_crawler_configuration.dart';
import 'custom_log_source_configuration_provider_identity.dart';

class const CustomLogSourceConfiguration({
  /// The configuration for the Glue Crawler for the third-party custom source.
  required final pulumi.Input<CustomLogSourceConfigurationCrawlerConfiguration>
  crawlerConfiguration,

  /// The identity of the log provider for the third-party custom source.
  required final pulumi.Input<CustomLogSourceConfigurationProviderIdentity>
  providerIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlerConfiguration':
          pulumi.Input.mapInputValue<
            CustomLogSourceConfigurationCrawlerConfiguration,
            Map<String, dynamic>
          >(crawlerConfiguration, (value) => value.toMap()),
      'providerIdentity':
          pulumi.Input.mapInputValue<
            CustomLogSourceConfigurationProviderIdentity,
            Map<String, dynamic>
          >(providerIdentity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerConfiguration: pulumi.decodeObjectInput(
        map['crawlerConfiguration'],
        CustomLogSourceConfigurationCrawlerConfiguration.fromMap,
      ),
      providerIdentity: pulumi.decodeObjectInput(
        map['providerIdentity'],
        CustomLogSourceConfigurationProviderIdentity.fromMap,
      ),
    );
  }
}
