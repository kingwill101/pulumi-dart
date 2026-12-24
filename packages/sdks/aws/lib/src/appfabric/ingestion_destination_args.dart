// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_destination_destination_configuration.dart';
import 'ingestion_destination_processing_configuration.dart';
import 'ingestion_destination_timeouts.dart';

/// {@template pulumi_appfabric_ingestion_destination_ingestion_destination_args_doc}
/// The set of arguments for IngestionDestination.
/// {@endtemplate}
/// {@macro pulumi_appfabric_ingestion_destination_ingestion_destination_args_doc}
class const IngestionDestinationArgs({
  /// ARN of the app bundle to use for the request.
  required final pulumi.Input<String> appBundleArn,

  /// Configuration for the destination of ingested data. See `destinationConfiguration` Block below.
  required final pulumi.Input<IngestionDestinationDestinationConfiguration>
  destinationConfiguration,

  /// ARN of the ingestion to use for the request.
  required final pulumi.Input<String> ingestionArn,

  /// Configuration for how ingested data is processed. See `processingConfiguration` Block below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<IngestionDestinationProcessingConfiguration>
  processingConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<IngestionDestinationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBundleArn': appBundleArn,
      'destinationConfiguration':
          pulumi.Input.mapInputValue<
            IngestionDestinationDestinationConfiguration,
            Map<String, dynamic>
          >(destinationConfiguration, (value) => value.toMap()),
      'ingestionArn': ingestionArn,
      'processingConfiguration':
          pulumi.Input.mapInputValue<
            IngestionDestinationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBundleArn: pulumi.decodeInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      destinationConfiguration: pulumi.decodeObjectInput(
        map['destinationConfiguration'],
        IngestionDestinationDestinationConfiguration.fromMap,
      ),
      ingestionArn: pulumi.decodeInput(
        map['ingestionArn'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeObjectInput(
        map['processingConfiguration'],
        IngestionDestinationProcessingConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        IngestionDestinationTimeouts.fromMap,
      ),
    );
  }
}
