import 'package:pulumi/pulumi.dart' as pulumi;

/// The extent of deviation required to trigger an alert. This will affect how tight the threshold is to the metric series pattern.
enum DynamicThresholdSensitivity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static DynamicThresholdSensitivity fromValue(String value) => switch (value) {
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError(
      'Unknown DynamicThresholdSensitivity value: $value',
    ),
  };
}
