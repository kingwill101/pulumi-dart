import 'package:pulumi/pulumi.dart' as pulumi;

/// **Beta Feature** The logging verbosity for device activity. If unspecified, DeviceRegistry.log_level will be used.
enum DeviceLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logLevelUnspecified("LOG_LEVEL_UNSPECIFIED"),
  none("NONE"),
  error("ERROR"),
  info("INFO"),
  debug("DEBUG");

  static DeviceLogLevel fromValue(String value) => switch (value) {
    "LOG_LEVEL_UNSPECIFIED" => .logLevelUnspecified,
    "NONE" => .none,
    "ERROR" => .error,
    "INFO" => .info,
    "DEBUG" => .debug,
    _ => throw ArgumentError('Unknown DeviceLogLevel value: $value'),
  };
}
