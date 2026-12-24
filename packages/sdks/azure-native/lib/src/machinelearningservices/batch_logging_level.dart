import 'package:pulumi/pulumi.dart' as pulumi;

/// Log verbosity for batch inferencing.
/// Increasing verbosity order for logging is : Warning, Info and Debug.
/// The default value is Info.
enum BatchLoggingLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  info("Info"),
  warning("Warning"),
  debug("Debug");

  static BatchLoggingLevel fromValue(String value) => switch (value) {
    "Info" => .info,
    "Warning" => .warning,
    "Debug" => .debug,
    _ => throw ArgumentError('Unknown BatchLoggingLevel value: $value'),
  };
}
