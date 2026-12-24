// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logging_configuration_destination_configuration_cloudwatch_logs.dart';
import 'logging_configuration_destination_configuration_firehose.dart';
import 'logging_configuration_destination_configuration_s3.dart';

class const LoggingConfigurationDestinationConfiguration({
  /// An Amazon CloudWatch Logs destination configuration where chat activity will be logged.
  final pulumi.Input<
    LoggingConfigurationDestinationConfigurationCloudwatchLogs?
  >?
  cloudwatchLogs,

  /// An Amazon Kinesis Data Firehose destination configuration where chat activity will be logged.
  final pulumi.Input<LoggingConfigurationDestinationConfigurationFirehose?>?
  firehose,

  /// An Amazon S3 destination configuration where chat activity will be logged.
  final pulumi.Input<LoggingConfigurationDestinationConfigurationS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfigurationDestinationConfigurationCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfigurationDestinationConfigurationFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingConfigurationDestinationConfigurationS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        LoggingConfigurationDestinationConfigurationCloudwatchLogs.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        LoggingConfigurationDestinationConfigurationFirehose.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        LoggingConfigurationDestinationConfigurationS3.fromMap,
      ),
    );
  }
}
