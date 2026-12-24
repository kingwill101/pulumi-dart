import 'package:pulumi/pulumi.dart' as pulumi;

/// the type of action that should occur when the scale rule fires.
enum ScaleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueChangeCount("ChangeCount"),
  valuePercentChangeCount("PercentChangeCount"),
  valueExactCount("ExactCount"),
  valueServiceAllowedNextValue("ServiceAllowedNextValue");

  static ScaleType fromValue(String value) => switch (value) {
    "ChangeCount" => .valueChangeCount,
    "PercentChangeCount" => .valuePercentChangeCount,
    "ExactCount" => .valueExactCount,
    "ServiceAllowedNextValue" => .valueServiceAllowedNextValue,
    _ => throw ArgumentError('Unknown ScaleType value: $value'),
  };
}
