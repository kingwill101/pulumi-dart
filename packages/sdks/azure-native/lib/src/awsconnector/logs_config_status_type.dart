import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum LogsConfigStatusType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static LogsConfigStatusType fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "ENABLED" => .eNABLED,
    _ => throw ArgumentError('Unknown LogsConfigStatusType value: $value'),
  };
}
