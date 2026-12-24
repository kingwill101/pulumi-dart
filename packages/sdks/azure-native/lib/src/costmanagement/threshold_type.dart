import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of threshold.
///
/// Supported for CategoryType(s): Cost.
enum ThresholdType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actual("Actual"),
  forecasted("Forecasted");

  static ThresholdType fromValue(String value) => switch (value) {
    "Actual" => .actual,
    "Forecasted" => .forecasted,
    _ => throw ArgumentError('Unknown ThresholdType value: $value'),
  };
}
