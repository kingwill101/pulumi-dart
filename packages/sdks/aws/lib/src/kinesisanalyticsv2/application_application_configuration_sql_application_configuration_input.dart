// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_input_input_parallelism.dart';
import 'application_application_configuration_sql_application_configuration_input_input_processing_configuration.dart';
import 'application_application_configuration_sql_application_configuration_input_input_schema.dart';
import 'application_application_configuration_sql_application_configuration_input_input_starting_position_configuration.dart';
import 'application_application_configuration_sql_application_configuration_input_kinesis_firehose_input.dart';
import 'application_application_configuration_sql_application_configuration_input_kinesis_streams_input.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationInput({
  /// In-application stream names.
  final pulumi.Input<List<String>?>? inAppStreamNames,

  /// Identifier of the input configuration.
  final pulumi.Input<String?>? inputId,

  /// Number of in-application streams to create. See `inputParallelism` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputParallelism?
  >?
  inputParallelism,

  /// Input processing configuration for the input. An input processor transforms records as they are received from the stream, before the application's SQL code executes. See `inputProcessingConfiguration` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfiguration?
  >?
  inputProcessingConfiguration,

  /// Format of the data in the streaming source, and how each data element maps to corresponding columns in the in-application stream that is being created. See `inputSchema` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchema
  >
  inputSchema,

  /// Point at which the application starts processing records from the streaming source. See `inputStartingPositionConfiguration` Block below.
  final pulumi.Input<
    List<
      ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputStartingPositionConfiguration
    >?
  >?
  inputStartingPositionConfigurations,

  /// If the streaming source is a Kinesis Data Firehose delivery stream, identifies the delivery stream's ARN. See `kinesisFirehoseInput` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisFirehoseInput?
  >?
  kinesisFirehoseInput,

  /// If the streaming source is a Kinesis data stream, identifies the stream's ARN. See `kinesisStreamsInput` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisStreamsInput?
  >?
  kinesisStreamsInput,

  /// Name prefix to use when creating an in-application stream.
  required final pulumi.Input<String> namePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inAppStreamNames': ?inAppStreamNames,
      'inputId': ?inputId,
      'inputParallelism':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputParallelism,
            Map<String, dynamic>
          >(inputParallelism, (value) => value.toMap()),
      'inputProcessingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfiguration,
            Map<String, dynamic>
          >(inputProcessingConfiguration, (value) => value.toMap()),
      'inputSchema':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchema,
            Map<String, dynamic>
          >(inputSchema, (value) => value.toMap()),
      'inputStartingPositionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputStartingPositionConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            inputStartingPositionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputStartingPositionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kinesisFirehoseInput':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisFirehoseInput,
            Map<String, dynamic>
          >(kinesisFirehoseInput, (value) => value.toMap()),
      'kinesisStreamsInput':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisStreamsInput,
            Map<String, dynamic>
          >(kinesisStreamsInput, (value) => value.toMap()),
      'namePrefix': namePrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inAppStreamNames: pulumi.decodeOptionalInput(
        map['inAppStreamNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputId: pulumi.decodeOptionalInput(map['inputId'], pulumi.decodeString),
      inputParallelism: pulumi.decodeOptionalObjectInput(
        map['inputParallelism'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputParallelism
            .fromMap,
      ),
      inputProcessingConfiguration: pulumi.decodeOptionalObjectInput(
        map['inputProcessingConfiguration'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputProcessingConfiguration
            .fromMap,
      ),
      inputSchema: pulumi.decodeObjectInput(
        map['inputSchema'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchema
            .fromMap,
      ),
      inputStartingPositionConfigurations: pulumi.decodeOptionalInput(
        map['inputStartingPositionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputStartingPositionConfiguration
              .fromMap,
        ),
      ),
      kinesisFirehoseInput: pulumi.decodeOptionalObjectInput(
        map['kinesisFirehoseInput'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisFirehoseInput
            .fromMap,
      ),
      kinesisStreamsInput: pulumi.decodeOptionalObjectInput(
        map['kinesisStreamsInput'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputKinesisStreamsInput
            .fromMap,
      ),
      namePrefix: pulumi.decodeInput(map['namePrefix'], pulumi.decodeString),
    );
  }
}
