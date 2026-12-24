// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_extended_s3_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration_dynamic_partitioning_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration_s3_backup_configuration.dart';

class const FirehoseDeliveryStreamExtendedS3Configuration({
  /// ARN of the S3 bucket.
  required final pulumi.Input<String> bucketArn,

  /// Buffer incoming data for the specified period of time, in seconds, before delivering it to the destination. The default value is 300.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs, before delivering it to the destination. The default value is 5. We recommend setting this value greater than the amount of data you typically ingest into the delivery stream in 10 seconds. For example, if you typically ingest data at 1 MB/sec, set this value to 10 MB or higher.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Compression format. If no value is specified, the default is `UNCOMPRESSED`. Other supported values are `GZIP`, `ZIP`, `Snappy`, & `HADOOP_SNAPPY`.
  final pulumi.Input<String?>? compressionFormat,

  /// Time zone you prefer. Valid values are `UTC` or a non-3-letter IANA time zones (for example, `America/Los_Angeles`). Default value is `UTC`.
  final pulumi.Input<String?>? customTimeZone,

  /// Nested argument for the serializer, deserializer, and schema for converting data from the JSON format to the Parquet or ORC format before writing it to Amazon S3. See `dataFormatConversionConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfiguration?
  >?
  dataFormatConversionConfiguration,

  /// Configuration for dynamic partitioning. Required when using [dynamic partitioning](https://docs.aws.amazon.com/firehose/latest/dev/dynamic-partitioning.html). See `dynamicPartitioningConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDynamicPartitioningConfiguration?
  >?
  dynamicPartitioningConfiguration,

  /// Prefix added to failed records before writing them to S3. Not currently supported for `redshift` destination. This prefix appears immediately following the bucket name. For information about how to specify this prefix, see [Custom Prefixes for Amazon S3 Objects](https://docs.aws.amazon.com/firehose/latest/dev/s3-prefixes.html).
  final pulumi.Input<String?>? errorOutputPrefix,

  /// File extension to override the default file extension (for example, `.json`).
  final pulumi.Input<String?>? fileExtension,

  /// KMS key ARN the stream will use to encrypt data. If not set, no encryption will be used.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Extra prefix added in front of the "YYYY/MM/DD/HH" time format prefix that is automatically used for delivered S3 files. Note that if the prefix ends with a slash, it appears as a folder in the S3 bucket.
  final pulumi.Input<String?>? prefix,

  /// Data processing configuration. See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// ARN of the AWS credentials.
  required final pulumi.Input<String> roleArn,

  /// Configuration for backup in Amazon S3. Required if `s3BackupMode` is `Enabled`. See `s3BackupConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationS3BackupConfiguration?
  >?
  s3BackupConfiguration,

  /// Amazon S3 backup mode. Valid values are `Disabled` and `Enabled`. Default value is `Disabled`.
  final pulumi.Input<String?>? s3BackupMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'compressionFormat': ?compressionFormat,
      'customTimeZone': ?customTimeZone,
      'dataFormatConversionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfiguration,
            Map<String, dynamic>
          >(dataFormatConversionConfiguration, (value) => value.toMap()),
      'dynamicPartitioningConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDynamicPartitioningConfiguration,
            Map<String, dynamic>
          >(dynamicPartitioningConfiguration, (value) => value.toMap()),
      'errorOutputPrefix': ?errorOutputPrefix,
      'fileExtension': ?fileExtension,
      'kmsKeyArn': ?kmsKeyArn,
      'prefix': ?prefix,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'roleArn': roleArn,
      's3BackupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationS3BackupConfiguration,
            Map<String, dynamic>
          >(s3BackupConfiguration, (value) => value.toMap()),
      's3BackupMode': ?s3BackupMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      bufferingInterval: pulumi.decodeOptionalInput(
        map['bufferingInterval'],
        pulumi.decodeInt,
      ),
      bufferingSize: pulumi.decodeOptionalInput(
        map['bufferingSize'],
        pulumi.decodeInt,
      ),
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        FirehoseDeliveryStreamExtendedS3ConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      compressionFormat: pulumi.decodeOptionalInput(
        map['compressionFormat'],
        pulumi.decodeString,
      ),
      customTimeZone: pulumi.decodeOptionalInput(
        map['customTimeZone'],
        pulumi.decodeString,
      ),
      dataFormatConversionConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataFormatConversionConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfiguration
            .fromMap,
      ),
      dynamicPartitioningConfiguration: pulumi.decodeOptionalObjectInput(
        map['dynamicPartitioningConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDynamicPartitioningConfiguration
            .fromMap,
      ),
      errorOutputPrefix: pulumi.decodeOptionalInput(
        map['errorOutputPrefix'],
        pulumi.decodeString,
      ),
      fileExtension: pulumi.decodeOptionalInput(
        map['fileExtension'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationProcessingConfiguration
            .fromMap,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      s3BackupConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3BackupConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationS3BackupConfiguration
            .fromMap,
      ),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
    );
  }
}
