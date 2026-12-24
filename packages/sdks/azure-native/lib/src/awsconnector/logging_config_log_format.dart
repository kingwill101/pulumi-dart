import 'package:pulumi/pulumi.dart' as pulumi;

/// The format in which Lambda sends your function's application and system logs to CloudWatch. Select between plain text and structured JSON.
enum LoggingConfigLogFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jSON("JSON"),
  text("Text");

  static LoggingConfigLogFormat fromValue(String value) => switch (value) {
    "JSON" => .jSON,
    "Text" => .text,
    _ => throw ArgumentError('Unknown LoggingConfigLogFormat value: $value'),
  };
}
