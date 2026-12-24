import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the override sensitivity to be applied when rule matches.
enum SensitivityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static SensitivityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown SensitivityType value: $value'),
  };
}
