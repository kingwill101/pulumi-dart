import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum SSEStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  dISABLING("DISABLING"),
  eNABLED("ENABLED"),
  eNABLING("ENABLING");

  static SSEStatus fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "DISABLING" => .dISABLING,
    "ENABLED" => .eNABLED,
    "ENABLING" => .eNABLING,
    _ => throw ArgumentError('Unknown SSEStatus value: $value'),
  };
}
