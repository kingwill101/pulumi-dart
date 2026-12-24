// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_redshift_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_redshift_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_redshift_configuration_s3_backup_configuration.dart';
import 'firehose_delivery_stream_redshift_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_redshift_configuration_secrets_manager_configuration.dart';

class const FirehoseDeliveryStreamRedshiftConfiguration({
  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamRedshiftConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// JDBC URL of the redshift cluster.
  required final pulumi.Input<String> clusterJdbcurl,

  /// Copy options for copying the data from the s3 intermediate bucket into redshift, for example to change the default delimiter. For valid values, see the [AWS documentation](http://docs.aws.amazon.com/firehose/latest/APIReference/API_CopyCommand.html).
  final pulumi.Input<String?>? copyOptions,

  /// Data table columns that will be targeted by the copy command.
  final pulumi.Input<String?>? dataTableColumns,

  /// Name of the table in the redshift cluster that the s3 bucket will copy to.
  required final pulumi.Input<String> dataTableName,

  /// Password for the username above. This value is required if `secretsManagerConfiguration` is not provided.
  final pulumi.Input<String?>? password,

  /// Data processing configuration. See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamRedshiftConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// Length of time during which Firehose retries delivery after a failure, starting from the initial request and including the first attempt. The default value is 3600 seconds (60 minutes). Firehose does not retry if the value of DurationInSeconds is 0 (zero) or if the first delivery attempt takes longer than the current value.
  final pulumi.Input<int?>? retryDuration,

  /// ARN of the role the stream assumes.
  required final pulumi.Input<String> roleArn,

  /// Configuration for backup in Amazon S3. Required if `s3BackupMode` is `Enabled`. See `s3BackupConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamRedshiftConfigurationS3BackupConfiguration?
  >?
  s3BackupConfiguration,

  /// Amazon S3 backup mode. Valid values are `Disabled` and `Enabled`. Default value is `Disabled`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamRedshiftConfigurationS3Configuration
  >
  s3Configuration,

  /// Secrets Manager configuration. See `secretsManagerConfiguration` block below for details. This value is required if `username` and `password` are not provided.
  final pulumi.Input<
    FirehoseDeliveryStreamRedshiftConfigurationSecretsManagerConfiguration?
  >?
  secretsManagerConfiguration,

  /// Username that the firehose delivery stream will assume. It is strongly recommended that the username and password provided is used exclusively for Amazon Kinesis Firehose purposes, and that the permissions for the account are restricted for Amazon Redshift INSERT permissions. This value is required if `secretsManagerConfiguration` is not provided.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamRedshiftConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'clusterJdbcurl': clusterJdbcurl,
      'copyOptions': ?copyOptions,
      'dataTableColumns': ?dataTableColumns,
      'dataTableName': dataTableName,
      'password': ?password,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamRedshiftConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': roleArn,
      's3BackupConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamRedshiftConfigurationS3BackupConfiguration,
            Map<String, dynamic>
          >(s3BackupConfiguration, (value) => value.toMap()),
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamRedshiftConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'secretsManagerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamRedshiftConfigurationSecretsManagerConfiguration,
            Map<String, dynamic>
          >(secretsManagerConfiguration, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLoggingOptions'],
        FirehoseDeliveryStreamRedshiftConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      clusterJdbcurl: pulumi.decodeInput(
        map['clusterJdbcurl'],
        pulumi.decodeString,
      ),
      copyOptions: pulumi.decodeOptionalInput(
        map['copyOptions'],
        pulumi.decodeString,
      ),
      dataTableColumns: pulumi.decodeOptionalInput(
        map['dataTableColumns'],
        pulumi.decodeString,
      ),
      dataTableName: pulumi.decodeInput(
        map['dataTableName'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamRedshiftConfigurationProcessingConfiguration
            .fromMap,
      ),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      s3BackupConfiguration: pulumi.decodeOptionalObjectInput(
        map['s3BackupConfiguration'],
        FirehoseDeliveryStreamRedshiftConfigurationS3BackupConfiguration
            .fromMap,
      ),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
      s3Configuration: pulumi.decodeObjectInput(
        map['s3Configuration'],
        FirehoseDeliveryStreamRedshiftConfigurationS3Configuration.fromMap,
      ),
      secretsManagerConfiguration: pulumi.decodeOptionalObjectInput(
        map['secretsManagerConfiguration'],
        FirehoseDeliveryStreamRedshiftConfigurationSecretsManagerConfiguration
            .fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
