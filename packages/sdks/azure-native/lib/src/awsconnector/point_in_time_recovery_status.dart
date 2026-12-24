import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PointInTimeRecoveryStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static PointInTimeRecoveryStatus fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "ENABLED" => .eNABLED,
    _ => throw ArgumentError('Unknown PointInTimeRecoveryStatus value: $value'),
  };
}
