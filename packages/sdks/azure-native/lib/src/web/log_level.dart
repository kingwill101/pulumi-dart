import 'package:pulumi/pulumi.dart' as pulumi;

/// Log level.
enum LogLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOff("Off"),
  valueVerbose("Verbose"),
  valueInformation("Information"),
  valueWarning("Warning"),
  valueError("Error");

  static LogLevel fromValue(String value) => switch (value) {
    "Off" => .valueOff,
    "Verbose" => .valueVerbose,
    "Information" => .valueInformation,
    "Warning" => .valueWarning,
    "Error" => .valueError,
    _ => throw ArgumentError('Unknown LogLevel value: $value'),
  };
}
