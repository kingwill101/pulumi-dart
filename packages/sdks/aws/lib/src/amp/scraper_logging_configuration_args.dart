// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scraper_logging_configuration_logging_destination.dart';
import 'scraper_logging_configuration_timeouts.dart';

/// {@template pulumi_amp_scraper_logging_configuration_scraper_logging_configuration_args_doc}
/// The set of arguments for ScraperLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_amp_scraper_logging_configuration_scraper_logging_configuration_args_doc}
class const ScraperLoggingConfigurationArgs({
  /// Configuration block for the logging destination. See `loggingDestination` Block below.
  required final pulumi.Input<ScraperLoggingConfigurationLoggingDestination>
  loggingDestination,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Scraper components to log. Valid values: `COLLECTOR`, `EXPORTER`, `SERVICE_DISCOVERY`.
  final pulumi.Input<List<String>?>? scraperComponents,

  /// ID of the scraper to configure logging for.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> scraperId,
  final pulumi.Input<ScraperLoggingConfigurationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'loggingDestination':
          pulumi.Input.mapInputValue<
            ScraperLoggingConfigurationLoggingDestination,
            Map<String, dynamic>
          >(loggingDestination, (value) => value.toMap()),
      'region': ?region,
      'scraperComponents': ?scraperComponents,
      'scraperId': scraperId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperLoggingConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      loggingDestination: pulumi.decodeObjectInput(
        map['loggingDestination'],
        ScraperLoggingConfigurationLoggingDestination.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scraperComponents: pulumi.decodeOptionalInput(
        map['scraperComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scraperId: pulumi.decodeInput(map['scraperId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ScraperLoggingConfigurationTimeouts.fromMap,
      ),
    );
  }
}
