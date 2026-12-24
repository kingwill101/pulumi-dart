import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ContinuousBackupsStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dISABLED("DISABLED"),
  eNABLED("ENABLED");

  static ContinuousBackupsStatus fromValue(String value) => switch (value) {
    "DISABLED" => .dISABLED,
    "ENABLED" => .eNABLED,
    _ => throw ArgumentError('Unknown ContinuousBackupsStatus value: $value'),
  };
}
