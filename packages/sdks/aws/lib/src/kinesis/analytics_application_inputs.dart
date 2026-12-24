// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_inputs_kinesis_firehose.dart';
import 'analytics_application_inputs_kinesis_stream.dart';
import 'analytics_application_inputs_parallelism.dart';
import 'analytics_application_inputs_processing_configuration.dart';
import 'analytics_application_inputs_schema.dart';
import 'analytics_application_inputs_starting_position_configuration.dart';

class const AnalyticsApplicationInputs({
  /// ARN of the Kinesis Analytics Application.
  final pulumi.Input<String?>? id,

  /// Kinesis Firehose configuration for the streaming source. Conflicts with `kinesisStream`. See `inputs.kinesis_firehose` Block below for details.
  final pulumi.Input<AnalyticsApplicationInputsKinesisFirehose?>?
  kinesisFirehose,

  /// Kinesis Stream configuration for the streaming source. Conflicts with `kinesisFirehose`. See `inputs.kinesis_stream` Block below for details.
  final pulumi.Input<AnalyticsApplicationInputsKinesisStream?>? kinesisStream,

  /// Name Prefix to use when creating an in-application stream.
  required final pulumi.Input<String> namePrefix,

  /// Number of Parallel in-application streams to create. See `inputs.parallelism` Block below for details.
  final pulumi.Input<AnalyticsApplicationInputsParallelism?>? parallelism,

  /// Processing Configuration to transform records as they are received from the stream. See `inputs.processing_configuration` Block below for details.
  final pulumi.Input<AnalyticsApplicationInputsProcessingConfiguration?>?
  processingConfiguration,

  /// Schema format of the data in the streaming source. See `inputs.schema` Block below for details.
  required final pulumi.Input<AnalyticsApplicationInputsSchema> schema,

  /// Point at which the application starts processing records from the streaming source. See `inputs.starting_position_configuration` Block below for details.
  final pulumi.Input<
    List<AnalyticsApplicationInputsStartingPositionConfiguration>?
  >?
  startingPositionConfigurations,

  /// Names of the in-application streams created for the input.
  final pulumi.Input<List<String>?>? streamNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kinesisFirehose':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsKinesisFirehose,
            Map<String, dynamic>
          >(kinesisFirehose, (value) => value.toMap()),
      'kinesisStream':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsKinesisStream,
            Map<String, dynamic>
          >(kinesisStream, (value) => value.toMap()),
      'namePrefix': namePrefix,
      'parallelism':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsParallelism,
            Map<String, dynamic>
          >(parallelism, (value) => value.toMap()),
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'schema':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationInputsSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'startingPositionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AnalyticsApplicationInputsStartingPositionConfiguration>,
            List<Map<String, dynamic>>
          >(
            startingPositionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyticsApplicationInputsStartingPositionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'streamNames': ?streamNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kinesisFirehose: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehose'],
        AnalyticsApplicationInputsKinesisFirehose.fromMap,
      ),
      kinesisStream: pulumi.decodeOptionalObjectInput(
        map['kinesisStream'],
        AnalyticsApplicationInputsKinesisStream.fromMap,
      ),
      namePrefix: pulumi.decodeInput(map['namePrefix'], pulumi.decodeString),
      parallelism: pulumi.decodeOptionalObjectInput(
        map['parallelism'],
        AnalyticsApplicationInputsParallelism.fromMap,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        AnalyticsApplicationInputsProcessingConfiguration.fromMap,
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        AnalyticsApplicationInputsSchema.fromMap,
      ),
      startingPositionConfigurations: pulumi.decodeOptionalInput(
        map['startingPositionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalyticsApplicationInputsStartingPositionConfiguration.fromMap,
        ),
      ),
      streamNames: pulumi.decodeOptionalInput(
        map['streamNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
