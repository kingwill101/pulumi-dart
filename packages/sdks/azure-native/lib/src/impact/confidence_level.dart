import 'package:pulumi/pulumi.dart' as pulumi;

/// Degree of confidence on the impact being a platform issue
enum ConfidenceLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  low("Low"),
  medium("Medium"),
  high("High");

  static ConfidenceLevel fromValue(String value) => switch (value) {
    "Low" => .low,
    "Medium" => .medium,
    "High" => .high,
    _ => throw ArgumentError('Unknown ConfidenceLevel value: $value'),
  };
}
