import 'package:pulumi/pulumi.dart' as pulumi;

/// Modeling frequency controls the modeling compute frequency.
enum ModelingFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static ModelingFrequency fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown ModelingFrequency value: $value'),
  };
}
