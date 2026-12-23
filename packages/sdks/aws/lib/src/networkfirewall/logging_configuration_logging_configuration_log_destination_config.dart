// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class LoggingConfigurationLoggingConfigurationLogDestinationConfig {
  /// Map describing the logging destination for the chosen `logDestinationType`. For an Amazon S3 bucket, specify the key `bucketName` with the name of the bucket and optionally specify the key `prefix` with a path (do not add a leading / in the `prefix` as the configuration will have two // when applied). For a CloudWatch log group, specify the key `logGroup` with the name of the CloudWatch log group. For a Kinesis Data Firehose delivery stream, specify the key `deliveryStream` with the name of the delivery stream.
  final pulumi.Input<Map<String, String>> logDestination;
  /// Location to send logs to. Valid values: `S3`, `CloudWatchLogs`, `KinesisDataFirehose`.
  final pulumi.Input<String> logDestinationType;
  /// Type of log to send. Valid values: `ALERT` or `FLOW` or `TLS`. Alert logs report traffic that matches a `StatefulRule` with an action setting that sends a log message. Flow logs are standard network traffic flow logs.
  final pulumi.Input<String> logType;

  /// Creates a new [LoggingConfigurationLoggingConfigurationLogDestinationConfig].
  /// [logDestination] Map describing the logging destination for the chosen `logDestinationType`. For an Amazon S3 bucket, specify the key `bucketName` with the name of the bucket and optionally specify the key `prefix` with a path (do not add a leading / in the `prefix` as the configuration will have two // when applied). For a CloudWatch log group, specify the key `logGroup` with the name of the CloudWatch log group. For a Kinesis Data Firehose delivery stream, specify the key `deliveryStream` with the name of the delivery stream.
  /// [logDestinationType] Location to send logs to. Valid values: `S3`, `CloudWatchLogs`, `KinesisDataFirehose`.
  /// [logType] Type of log to send. Valid values: `ALERT` or `FLOW` or `TLS`. Alert logs report traffic that matches a `StatefulRule` with an action setting that sends a log message. Flow logs are standard network traffic flow logs.
  const LoggingConfigurationLoggingConfigurationLogDestinationConfig({
    required this.logDestination,
    required this.logDestinationType,
    required this.logType,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestination': logDestination,
      'logDestinationType': logDestinationType,
      'logType': logType,
    };
  }

  factory LoggingConfigurationLoggingConfigurationLogDestinationConfig.fromMap(Map<String, dynamic> map) {
    return LoggingConfigurationLoggingConfigurationLogDestinationConfig(
      logDestination: pulumi.Input.fromValue((map['logDestination'] as Map).cast<String, String>()),
      logDestinationType: pulumi.Input.fromValue(map['logDestinationType'] as String),
      logType: pulumi.Input.fromValue(map['logType'] as String),
    );
  }
}
