import 'package:pulumi/pulumi.dart' as pulumi;

/// The verbosity of logs persisted on the connected registry.
enum LogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDebug("Debug"),
  valueInformation("Information"),
  valueWarning("Warning"),
  valueError("Error"),
  valueNone("None");

  static LogLevel fromValue(String value) => switch (value) {
    "Debug" => .valueDebug,
    "Information" => .valueInformation,
    "Warning" => .valueWarning,
    "Error" => .valueError,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown LogLevel value: $value'),
  };
}
