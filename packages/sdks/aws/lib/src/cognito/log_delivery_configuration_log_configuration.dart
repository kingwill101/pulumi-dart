// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_delivery_configuration_log_configuration_cloud_watch_logs_configuration.dart';
import 'log_delivery_configuration_log_configuration_firehose_configuration.dart';
import 'log_delivery_configuration_log_configuration_s3_configuration.dart';

class const LogDeliveryConfigurationLogConfiguration({
  /// Configuration for CloudWatch Logs delivery. See CloudWatch Logs Configuration below.
  final pulumi.Input<
    LogDeliveryConfigurationLogConfigurationCloudWatchLogsConfiguration?
  >?
  cloudWatchLogsConfiguration,

  /// The event source to configure logging for. Valid values are `userNotification` and `userAuthEvents`.
  required final pulumi.Input<String> eventSource,

  /// Configuration for Kinesis Data Firehose delivery. See Firehose Configuration below.
  final pulumi.Input<
    LogDeliveryConfigurationLogConfigurationFirehoseConfiguration?
  >?
  firehoseConfiguration,

  /// The log level to set for the event source. Valid values are `ERROR` and `INFO`.
  required final pulumi.Input<String> logLevel,

  /// Configuration for S3 delivery. See S3 Configuration below.
  ///
  /// &gt; **Note:** At least one destination configuration (`cloudWatchLogsConfiguration`, `firehoseConfiguration`, or `s3Configuration`) must be specified for each log configuration.
  final pulumi.Input<LogDeliveryConfigurationLogConfigurationS3Configuration?>?
  s3Configuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogDeliveryConfigurationLogConfigurationCloudWatchLogsConfiguration,
            Map<String, dynamic>
          >(cloudWatchLogsConfiguration, (value) => value.toMap()),
      'eventSource': eventSource,
      'firehoseConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogDeliveryConfigurationLogConfigurationFirehoseConfiguration,
            Map<String, dynamic>
          >(firehoseConfiguration, (value) => value.toMap()),
      'logLevel': logLevel,
      's3Configuration':
          ?pulumi.Input.mapOptionalInputValue<
            LogDeliveryConfigurationLogConfigurationS3Configuration,
            Map<String, dynamic>
          >(s3Configuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogsConfiguration: pulumi.decodeOptionalObjectInput(
        map['cloudWatchLogsConfiguration'],
        LogDeliveryConfigurationLogConfigurationCloudWatchLogsConfiguration
            .fromMap,
      ),
      eventSource: pulumi.decodeInput(map['eventSource'], pulumi.decodeString),
      firehoseConfiguration: pulumi.decodeOptionalObjectInput(
        map['firehoseConfiguration'],
        LogDeliveryConfigurationLogConfigurationFirehoseConfiguration.fromMap,
      ),
      logLevel: pulumi.decodeInput(map['logLevel'], pulumi.decodeString),
      s3Configuration: pulumi.decodeOptionalObjectInput(
        map['s3Configuration'],
        LogDeliveryConfigurationLogConfigurationS3Configuration.fromMap,
      ),
    );
  }
}
