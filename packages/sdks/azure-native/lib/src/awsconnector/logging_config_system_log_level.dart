import 'package:pulumi/pulumi.dart' as pulumi;

/// Set this property to filter the system logs for your function that Lambda sends to CloudWatch. Lambda only sends system logs at the selected level of detail and lower, where ``DEBUG`` is the highest level and ``WARN`` is the lowest.
enum LoggingConfigSystemLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dEBUG("DEBUG"),
  iNFO("INFO"),
  wARN("WARN");

  static LoggingConfigSystemLogLevel fromValue(String value) => switch (value) {
    "DEBUG" => .dEBUG,
    "INFO" => .iNFO,
    "WARN" => .wARN,
    _ => throw ArgumentError(
      'Unknown LoggingConfigSystemLogLevel value: $value',
    ),
  };
}
