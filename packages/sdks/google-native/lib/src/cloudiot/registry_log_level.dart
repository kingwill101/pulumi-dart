import 'package:pulumi/pulumi.dart' as pulumi;

/// **Beta Feature** The default logging verbosity for activity from devices in this registry. The verbosity level can be overridden by Device.log_level.
enum RegistryLogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logLevelUnspecified("LOG_LEVEL_UNSPECIFIED"),
  none("NONE"),
  error("ERROR"),
  info("INFO"),
  debug("DEBUG");

  static RegistryLogLevel fromValue(String value) => switch (value) {
    "LOG_LEVEL_UNSPECIFIED" => .logLevelUnspecified,
    "NONE" => .none,
    "ERROR" => .error,
    "INFO" => .info,
    "DEBUG" => .debug,
    _ => throw ArgumentError('Unknown RegistryLogLevel value: $value'),
  };
}
