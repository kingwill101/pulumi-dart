import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the log level for the Dapr sidecar. Allowed values are debug, info, warn, error. Default is info.
enum LogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInfo("info"),
  valueDebug("debug"),
  valueWarn("warn"),
  valueError("error");

  static LogLevel fromValue(String value) => switch (value) {
    "info" => .valueInfo,
    "debug" => .valueDebug,
    "warn" => .valueWarn,
    "error" => .valueError,
    _ => throw ArgumentError('Unknown LogLevel value: $value'),
  };
}
