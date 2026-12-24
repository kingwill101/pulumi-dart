import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the log level for the Dapr sidecar. Allowed values are debug, info, warn, error. Default is info.
enum DaprLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  info("info"),
  debug("debug"),
  warn("warn"),
  error("error");

  static DaprLogLevel fromValue(String value) => switch (value) {
    "info" => .info,
    "debug" => .debug,
    "warn" => .warn,
    "error" => .error,
    _ => throw ArgumentError('Unknown DaprLogLevel value: $value'),
  };
}
