// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_splunk_configuration_cloudwatch_logging_options.dart';
import 'firehose_delivery_stream_splunk_configuration_processing_configuration.dart';
import 'firehose_delivery_stream_splunk_configuration_s3_configuration.dart';
import 'firehose_delivery_stream_splunk_configuration_secrets_manager_configuration.dart';

class const FirehoseDeliveryStreamSplunkConfiguration({
  /// Buffer incoming data for the specified period of time, in seconds between 0 to 60, before delivering it to the destination.  The default value is 60s.
  final pulumi.Input<int?>? bufferingInterval,

  /// Buffer incoming data to the specified size, in MBs between 1 to 5, before delivering it to the destination.  The default value is 5MB.
  final pulumi.Input<int?>? bufferingSize,

  /// CloudWatch Logging Options for the delivery stream. See `cloudwatchLoggingOptions` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSplunkConfigurationCloudwatchLoggingOptions?
  >?
  cloudwatchLoggingOptions,

  /// Amount of time, in seconds between 180 and 600, that Kinesis Firehose waits to receive an acknowledgment from Splunk after it sends it data.
  final pulumi.Input<int?>? hecAcknowledgmentTimeout,

  /// HTTP Event Collector (HEC) endpoint to which Kinesis Firehose sends your data.
  required final pulumi.Input<String> hecEndpoint,

  /// HEC endpoint type. Valid values are `Raw` or `Event`. The default value is `Raw`.
  final pulumi.Input<String?>? hecEndpointType,

  /// GUID that you obtain from your Splunk cluster when you create a new HEC endpoint. This value is required if `secretsManagerConfiguration` is not provided.
  final pulumi.Input<String?>? hecToken,

  /// Data processing configuration.  See `processingConfiguration` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamSplunkConfigurationProcessingConfiguration?
  >?
  processingConfiguration,

  /// After an initial failure to deliver to Splunk, the total amount of time, in seconds between 0 to 7200, during which Firehose re-attempts delivery (including the first attempt).  After this time has elapsed, the failed documents are written to Amazon S3.  The default value is 300s.  There will be no retry if the value is 0.
  final pulumi.Input<int?>? retryDuration,

  /// How documents should be delivered to Amazon S3.  Valid values are `FailedEventsOnly` and `AllEvents`.  Default value is `FailedEventsOnly`.
  final pulumi.Input<String?>? s3BackupMode,

  /// S3 Configuration. See `s3Configuration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamSplunkConfigurationS3Configuration
  >
  s3Configuration,

  /// Secrets Manager configuration. See `secretsManagerConfiguration` block below for details. This value is required if `hecToken` is not provided.
  final pulumi.Input<
    FirehoseDeliveryStreamSplunkConfigurationSecretsManagerConfiguration?
  >?
  secretsManagerConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferingInterval': ?bufferingInterval,
      'bufferingSize': ?bufferingSize,
      'cloudwatchLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSplunkConfigurationCloudwatchLoggingOptions,
            Map<String, dynamic>
          >(cloudwatchLoggingOptions, (value) => value.toMap()),
      'hecAcknowledgmentTimeout': ?hecAcknowledgmentTimeout,
      'hecEndpoint': hecEndpoint,
      'hecEndpointType': ?hecEndpointType,
      'hecToken': ?hecToken,
      'processingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSplunkConfigurationProcessingConfiguration,
            Map<String, dynamic>
          >(processingConfiguration, (value) => value.toMap()),
      'retryDuration': ?retryDuration,
      's3BackupMode': ?s3BackupMode,
      's3Configuration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamSplunkConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
      'secretsManagerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamSplunkConfigurationSecretsManagerConfiguration,
            Map<String, dynamic>
          >(secretsManagerConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        FirehoseDeliveryStreamSplunkConfigurationCloudwatchLoggingOptions
            .fromMap,
      ),
      hecAcknowledgmentTimeout: pulumi.decodeOptionalInput(
        map['hecAcknowledgmentTimeout'],
        pulumi.decodeInt,
      ),
      hecEndpoint: pulumi.decodeInput(map['hecEndpoint'], pulumi.decodeString),
      hecEndpointType: pulumi.decodeOptionalInput(
        map['hecEndpointType'],
        pulumi.decodeString,
      ),
      hecToken: pulumi.decodeOptionalInput(
        map['hecToken'],
        pulumi.decodeString,
      ),
      processingConfiguration: pulumi.decodeOptionalObjectInput(
        map['processingConfiguration'],
        FirehoseDeliveryStreamSplunkConfigurationProcessingConfiguration
            .fromMap,
      ),
      retryDuration: pulumi.decodeOptionalInput(
        map['retryDuration'],
        pulumi.decodeInt,
      ),
      s3BackupMode: pulumi.decodeOptionalInput(
        map['s3BackupMode'],
        pulumi.decodeString,
      ),
      s3Configuration: pulumi.decodeObjectInput(
        map['s3Configuration'],
        FirehoseDeliveryStreamSplunkConfigurationS3Configuration.fromMap,
      ),
      secretsManagerConfiguration: pulumi.decodeOptionalObjectInput(
        map['secretsManagerConfiguration'],
        FirehoseDeliveryStreamSplunkConfigurationSecretsManagerConfiguration
            .fromMap,
      ),
    );
  }
}
