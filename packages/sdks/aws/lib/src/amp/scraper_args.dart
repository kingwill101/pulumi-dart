// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scraper_destination.dart';
import 'scraper_exporter.dart';
import 'scraper_role_configuration.dart';
import 'scraper_source.dart';
import 'scraper_timeouts.dart';

/// {@template pulumi_amp_scraper_scraper_args_doc}
/// The set of arguments for Scraper.
/// {@endtemplate}
/// {@macro pulumi_amp_scraper_scraper_args_doc}
class const ScraperArgs({
  /// Name to associate with the managed scraper. This is for your use, and does not need to be unique.
  final pulumi.Input<String?>? alias,

  /// Configuration block for the managed scraper to send metrics to. See `destination` Block for details.
  required final pulumi.Input<ScraperDestination> destination,

  /// Configuration block for additional exporters. See `exporter` Block for details.
  final pulumi.Input<ScraperExporter?>? exporter,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block to enable writing to an Amazon Managed Service for Prometheus workspace in a different account. See `roleConfiguration` Block for details.
  final pulumi.Input<ScraperRoleConfiguration?>? roleConfiguration,

  /// Configuration file to use in the new scraper. For more information, see [Scraper configuration](https://docs.aws.amazon.com/prometheus/latest/userguide/AMP-collector-how-to.html#AMP-collector-configuration).
  required final pulumi.Input<String> scrapeConfiguration,

  /// Configuration block to specify where the managed scraper will collect metrics from. See `source` Block for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ScraperSource?>? source,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ScraperTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': ?alias,
      'destination':
          pulumi.Input.mapInputValue<ScraperDestination, Map<String, dynamic>>(
            destination,
            (value) => value.toMap(),
          ),
      'exporter':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperExporter,
            Map<String, dynamic>
          >(exporter, (value) => value.toMap()),
      'region': ?region,
      'roleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperRoleConfiguration,
            Map<String, dynamic>
          >(roleConfiguration, (value) => value.toMap()),
      'scrapeConfiguration': scrapeConfiguration,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ScraperTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeOptionalInput(map['alias'], pulumi.decodeString),
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ScraperDestination.fromMap,
      ),
      exporter: pulumi.decodeOptionalObjectInput(
        map['exporter'],
        ScraperExporter.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleConfiguration: pulumi.decodeOptionalObjectInput(
        map['roleConfiguration'],
        ScraperRoleConfiguration.fromMap,
      ),
      scrapeConfiguration: pulumi.decodeInput(
        map['scrapeConfiguration'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ScraperSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ScraperTimeouts.fromMap,
      ),
    );
  }
}
