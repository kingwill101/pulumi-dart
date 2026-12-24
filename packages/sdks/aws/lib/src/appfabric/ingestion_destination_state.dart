// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingestion_destination_destination_configuration.dart';
import 'ingestion_destination_processing_configuration.dart';
import 'ingestion_destination_timeouts.dart';

/// Input properties used for looking up and filtering IngestionDestination resources.
class const IngestionDestinationState({
  /// ARN of the app bundle to use for the request.
  final pulumi.Input<String?>? appBundleArn,

  /// ARN of the Ingestion Destination.
  final pulumi.Input<String?>? arn,

  /// Configuration for the destination of ingested data. See `destinationConfiguration` Block below.
  final pulumi.Input<IngestionDestinationDestinationConfiguration?>?
  destinationConfiguration,

  /// ARN of the ingestion to use for the request.
  final pulumi.Input<String?>? ingestionArn,

  /// Configuration for how ingested data is processed. See `processingConfiguration` Block below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<IngestionDestinationProcessingConfiguration?>?
  processingConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<IngestionDestinationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appBundleArn': ?appBundleArn,
      'arn': ?arn,
      'destinationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationDestinationConfiguration,
            Map<String, dynamic>
          >(destinationConfiguration, (value) => value.toMap()),
      'ingestionArn': ?ingestionArn,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionDestinationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appBundleArn: pulumi.decodeOptionalInput(
        map['appBundleArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      destinationConfiguration: pulumi.decodeOptionalObjectInput(
        map['destinationConfiguration'],
        IngestionDestinationDestinationConfiguration.fromMap,
      ),
      ingestionArn: pulumi.decodeOptionalInput(
        map['ingestionArn'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        IngestionDestinationProcessingConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        IngestionDestinationTimeouts.fromMap,
      ),
    );
  }
}
