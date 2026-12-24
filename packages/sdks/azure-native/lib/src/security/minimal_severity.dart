import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the minimal alert severity which will be sent as email notifications
enum MinimalSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  high("High"),
  medium("Medium"),
  low("Low");

  static MinimalSeverity fromValue(String value) => switch (value) {
    "High" => .high,
    "Medium" => .medium,
    "Low" => .low,
    _ => throw ArgumentError('Unknown MinimalSeverity value: $value'),
  };
}
