// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_http_endpoint_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_http_endpoint_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_http_endpoint_configuration_request_configuration.dart';
import 'firehose_delivery_stream_http_endpoint_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_http_endpoint_configuration_secrets_manager_configuration.dart';

class const FirehoseDeliveryStreamHttpEndpointConfiguration({
  /// Access key required for Kinesis Firehose to authenticate with the HTTP endpoint selected as the destination.
  final pulumi.Input<String?>? accessKey,

  /// Buffer incoming data for the specified period of time, in seconds, before delivering it to the destination. The default value is 300 (5 minutes).
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs, before delivering it to the destination. The default value is 5.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamHttpEndpointConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// HTTP endpoint name.
  final pulumi.Input<String?>? name,

  /// Data processing configuration.  See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamHttpEndpointConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// Request configuration.  See `requestConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfiguration?
  >?
  requestConfiguration,

  /// Total amount of seconds Firehose spends on retries. This duration starts after the initial attempt fails, It does not include the time periods during which Firehose waits for acknowledgment from the specified destination after each attempt. Valid values between `0` and `7200`. Default is `300`.
  final pulumi.Input<int?>? retryDuration,

  /// Kinesis Data Firehose uses this IAM role for all the permissions that the delivery stream needs. The pattern needs to be `arn:.*`.
  final pulumi.Input<String?>? roleArn,

  /// How documents should be delivered to Amazon S3.  Valid values are `FailedDataOnly` and `AllData`.  Default value is `FailedDataOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamHttpEndpointConfigurationS3Configuration
  >
  s3Configuration,

  /// Secret Manager Configuration. See `secretsManagerConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamHttpEndpointConfigurationSecretsManagerConfiguration?
  >?
  secretsManagerConfiguration,

  /// HTTP endpoint URL to which Kinesis Firehose sends your data. Refer to the target vendor's documentation for the correct intake URL (for example, [New Relic](https://docs.newrelic.com/docs/infrastructure/amazon-integrations/connect/aws-firehose/) or [Datadog](https://docs.datadoghq.com/integrations/amazon_kinesis_data_firehose/)).
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamHttpEndpointConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'name': ?name,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamHttpEndpointConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'requestConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfiguration,
            Map<String, dynamic>
          >(requestConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      'roleArn': ?roleArn,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamHttpEndpointConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'secretsManagerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamHttpEndpointConfigurationSecretsManagerConfiguration,
            Map<String, dynamic>
          >(secretsManagerConfiguration, (value) => value.toMap()),
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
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
        FirehoseDeliveryStreamHttpEndpointConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamHttpEndpointConfigurationProcessingConfiguration
            .fromMap,
      ),
      requestConfiguration: pulumi.decodeOptionalObjectInput(
        map['requestConfiguration'],
        FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfiguration
            .fromMap,
      ),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
      s3Configuration: pulumi.decodeObjectInput(
        map['s3Configuration'],
        FirehoseDeliveryStreamHttpEndpointConfigurationS3Configuration.fromMap,
      ),
      secretsManagerConfiguration: pulumi.decodeOptionalObjectInput(
        map['secretsManagerConfiguration'],
        FirehoseDeliveryStreamHttpEndpointConfigurationSecretsManagerConfiguration
            .fromMap,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
