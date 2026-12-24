import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the override sensitivity to be applied when rule matches.
enum SensitivityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  low("Low"),
  medium("Medium"),
  high("High");

  static SensitivityType fromValue(String value) => switch (value) {
    "Low" => .low,
    "Medium" => .medium,
    "High" => .high,
    _ => throw ArgumentError('Unknown SensitivityType value: $value'),
  };
}
