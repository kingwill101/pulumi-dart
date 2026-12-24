import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of destination to which the flow log data is to be published. Flow log data can be published to CloudWatch Logs or Amazon S3.
enum LogDestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cloudWatchLogs("cloud-watch-logs"),
  kinesisDataFirehose("kinesis-data-firehose"),
  s3("s3");

  static LogDestinationType fromValue(String value) => switch (value) {
    "cloud-watch-logs" => .cloudWatchLogs,
    "kinesis-data-firehose" => .kinesisDataFirehose,
    "s3" => .s3,
    _ => throw ArgumentError('Unknown LogDestinationType value: $value'),
  };
}
