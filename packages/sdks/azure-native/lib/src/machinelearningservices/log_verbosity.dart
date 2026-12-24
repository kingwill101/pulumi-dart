import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for setting log verbosity.
enum LogVerbosity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSet("NotSet"),
  debug("Debug"),
  info("Info"),
  warning("Warning"),
  error("Error"),
  critical("Critical");

  static LogVerbosity fromValue(String value) => switch (value) {
    "NotSet" => .notSet,
    "Debug" => .debug,
    "Info" => .info,
    "Warning" => .warning,
    "Error" => .error,
    "Critical" => .critical,
    _ => throw ArgumentError('Unknown LogVerbosity value: $value'),
  };
}
