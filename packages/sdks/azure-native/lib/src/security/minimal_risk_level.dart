import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the minimal attach path risk level which will be sent as email notifications
enum MinimalRiskLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  critical("Critical"),
  high("High"),
  medium("Medium"),
  low("Low");

  static MinimalRiskLevel fromValue(String value) => switch (value) {
    "Critical" => .critical,
    "High" => .high,
    "Medium" => .medium,
    "Low" => .low,
    _ => throw ArgumentError('Unknown MinimalRiskLevel value: $value'),
  };
}
