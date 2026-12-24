// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_iceberg_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_iceberg_configuration_destination_table_configuration.dart';
import 'firehose_delivery_stream_iceberg_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_iceberg_configuration_s3_configuration.dart';

class const FirehoseDeliveryStreamIcebergConfiguration({
  /// Whether to enable append only operations. When set, Firehose only performs insert operations on the destination Apache Iceberg Tables.
  final pulumi.Input<bool?>? appendOnly,

  /// Buffer incoming data for the specified period of time, in seconds between 0 and 900, before delivering it to the destination. The default value is 300.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 and 128, before delivering it to the destination. The default value is 5.
  final pulumi.Input<int?>? bufferingSize,

  /// Glue catalog ARN identifier of the destination Apache Iceberg Tables. You must specify the ARN in the format `arn:aws:glue:region:account-id:catalog`.
  required final pulumi.Input<String> catalogArn,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamIcebergConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Destination table configurations which Firehose uses to deliver data to Apache Iceberg Tables. Firehose will write data with insert if table specific configuration is not provided. See `destinationTableConfiguration` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamIcebergConfigurationDestinationTableConfiguration
    >?
  >?
  destinationTableConfigurations,

  /// Data processing configuration.  See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamIcebergConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// Period of time, in seconds between 0 to 7200, during which Firehose retries to deliver data to the specified destination.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the IAM role to be assumed by Firehose for calling Apache Iceberg Tables.
  required final pulumi.Input<String> roleArn,

  /// Amazon S3 backup mode. Valid values are `FailedDataOnly` and `AllData`. Default value is `FailedDataOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamIcebergConfigurationS3Configuration
  >
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendOnly': ?appendOnly,
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'catalogArn': catalogArn,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamIcebergConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'destinationTableConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirehoseDeliveryStreamIcebergConfigurationDestinationTableConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            destinationTableConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamIcebergConfigurationDestinationTableConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamIcebergConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamIcebergConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendOnly: pulumi.decodeOptionalInput(
        map['appendOnly'],
        pulumi.decodeBool,
      ),
      bufferingInterval: pulumi.decodeOptionalInput(
        map['bufferingInterval'],
        pulumi.decodeInt,
      ),
      bufferingSize: pulumi.decodeOptionalInput(
        map['bufferingSize'],
        pulumi.decodeInt,
      ),
      catalogArn: pulumi.decodeInput(map['catalogArn'], pulumi.decodeString),
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        FirehoseDeliveryStreamIcebergConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      destinationTableConfigurations: pulumi.decodeOptionalInput(
        map['destinationTableConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          FirehoseDeliveryStreamIcebergConfigurationDestinationTableConfiguration
              .fromMap,
        ),
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamIcebergConfigurationProcessingConfiguration
            .fromMap,
      ),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
      s3Configuration: pulumi.decodeObjectInput(
        map['s3Configuration'],
        FirehoseDeliveryStreamIcebergConfigurationS3Configuration.fromMap,
      ),
    );
  }
}
