// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_snowflake_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_snowflake_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_snowflake_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_snowflake_configuration_secrets_manager_configuration.dart';
import 'firehose_delivery_stream_snowflake_configuration_snowflake_role_configuration.dart';
import 'firehose_delivery_stream_snowflake_configuration_snowflake_vpc_configuration.dart';

class const FirehoseDeliveryStreamSnowflakeConfiguration({
  /// URL of the Snowflake account. Format: https://[accountIdentifier].snowflakecomputing.com.
  required final pulumi.Input<String> accountUrl,

  /// Buffer incoming data for the specified period of time, in seconds between 0 to 900, before delivering it to the destination.  The default value is 0s.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 to 128, before delivering it to the destination.  The default value is 1MB.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Name of the content column.
  final pulumi.Input<String?>? contentColumnName,

  /// Data loading option.
  final pulumi.Input<String?>? dataLoadingOption,

  /// Snowflake database name.
  required final pulumi.Input<String> database,

  /// Passphrase for the private key.
  final pulumi.Input<String?>? keyPassphrase,

  /// Name of the metadata column.
  final pulumi.Input<String?>? metadataColumnName,

  /// Private key for authentication. This value is required if `secretsManagerConfiguration` is not provided.
  final pulumi.Input<String?>? privateKey,

  /// Processing configuration. See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// After an initial failure to deliver to Snowflake, the total amount of time, in seconds between 0 to 7200, during which Firehose re-attempts delivery (including the first attempt).  After this time has elapsed, the failed documents are written to Amazon S3.  The default value is 60s.  There will be no retry if the value is 0.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the IAM role.
  required final pulumi.Input<String> roleArn,

  /// S3 backup mode.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationS3Configuration
  >
  s3Configuration,

  /// Snowflake schema name.
  required final pulumi.Input<String> schema,

  /// Secrets Manager configuration. See `secretsManagerConfiguration` block below for details. This value is required if `user` and `privateKey` are not provided.
  final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationSecretsManagerConfiguration?
  >?
  secretsManagerConfiguration,

  /// Configuration for Snowflake role. See `snowflakeRoleConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeRoleConfiguration?
  >?
  snowflakeRoleConfiguration,

  /// VPC configuration for Snowflake. See `snowflakeVpcConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeVpcConfiguration?
  >?
  snowflakeVpcConfiguration,

  /// Snowflake table name.
  required final pulumi.Input<String> table,

  /// User for authentication. This value is required if `secretsManagerConfiguration` is not provided.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountUrl': accountUrl,
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'contentColumnName': ?contentColumnName,
      'dataLoadingOption': ?dataLoadingOption,
      'database': database,
      'keyPassphrase': ?keyPassphrase,
      'metadataColumnName': ?metadataColumnName,
      'privateKey': ?privateKey,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'schema': schema,
      'secretsManagerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationSecretsManagerConfiguration,
            Map<String, dynamic>
          >(secretsManagerConfiguration, (value) => value.toMap()),
      'snowflakeRoleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeRoleConfiguration,
            Map<String, dynamic>
          >(snowflakeRoleConfiguration, (value) => value.toMap()),
      'snowflakeVpcConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeVpcConfiguration,
            Map<String, dynamic>
          >(snowflakeVpcConfiguration, (value) => value.toMap()),
      'table': table,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountUrl: pulumi.decodeInput(map['accountUrl'], pulumi.decodeString),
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
        FirehoseDeliveryStreamSnowflakeConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      contentColumnName: pulumi.decodeOptionalInput(
        map['contentColumnName'],
        pulumi.decodeString,
      ),
      dataLoadingOption: pulumi.decodeOptionalInput(
        map['dataLoadingOption'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      keyPassphrase: pulumi.decodeOptionalInput(
        map['keyPassphrase'],
        pulumi.decodeString,
      ),
      metadataColumnName: pulumi.decodeOptionalInput(
        map['metadataColumnName'],
        pulumi.decodeString,
      ),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamSnowflakeConfigurationProcessingConfiguration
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
        FirehoseDeliveryStreamSnowflakeConfigurationS3Configuration.fromMap,
      ),
      schema: pulumi.decodeInput(map['schema'], pulumi.decodeString),
      secretsManagerConfiguration: pulumi.decodeOptionalObjectInput(
        map['secretsManagerConfiguration'],
        FirehoseDeliveryStreamSnowflakeConfigurationSecretsManagerConfiguration
            .fromMap,
      ),
      snowflakeRoleConfiguration: pulumi.decodeOptionalObjectInput(
        map['snowflakeRoleConfiguration'],
        FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeRoleConfiguration
            .fromMap,
      ),
      snowflakeVpcConfiguration: pulumi.decodeOptionalObjectInput(
        map['snowflakeVpcConfiguration'],
        FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeVpcConfiguration
            .fromMap,
      ),
      table: pulumi.decodeInput(map['table'], pulumi.decodeString),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
