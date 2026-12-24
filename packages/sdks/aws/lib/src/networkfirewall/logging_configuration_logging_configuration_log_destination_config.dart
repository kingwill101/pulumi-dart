// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggingConfigurationLoggingConfigurationLogDestinationConfig({
  /// Map describing the logging destination for the chosen `logDestinationType`. For an Amazon S3 bucket, specify the key `bucketName` with the name of the bucket and optionally specify the key `prefix` with a path (do not add a leading / in the `prefix` as the configuration will have two // when applied). For a CloudWatch log group, specify the key `logGroup` with the name of the CloudWatch log group. For a Kinesis Data Firehose delivery stream, specify the key `deliveryStream` with the name of the delivery stream.
  required final pulumi.Input<Map<String, String>> logDestination,

  /// Location to send logs to. Valid values: `S3`, `CloudWatchLogs`, `KinesisDataFirehose`.
  required final pulumi.Input<String> logDestinationType,

  /// Type of log to send. Valid values: `ALERT` or `FLOW` or `TLS`. Alert logs report traffic that matches a `StatefulRule` with an action setting that sends a log message. Flow logs are standard network traffic flow logs.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDestination': logDestination,
      'logDestinationType': logDestinationType,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDestination: pulumi.decodeInput(
        map['logDestination'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      logDestinationType: pulumi.decodeInput(
        map['logDestinationType'],
        pulumi.decodeString,
      ),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
