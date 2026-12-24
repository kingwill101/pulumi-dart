import 'package:pulumi/pulumi.dart' as pulumi;

/// Property protocol
enum LoggingConfigProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  application("application"),
  firehose("firehose"),
  httpS("http/s"),
  lambda("lambda"),
  sqs("sqs");

  static LoggingConfigProtocol fromValue(String value) => switch (value) {
    "application" => .application,
    "firehose" => .firehose,
    "http/s" => .httpS,
    "lambda" => .lambda,
    "sqs" => .sqs,
    _ => throw ArgumentError('Unknown LoggingConfigProtocol value: $value'),
  };
}
