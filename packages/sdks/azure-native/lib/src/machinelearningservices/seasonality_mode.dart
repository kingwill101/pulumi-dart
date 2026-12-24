import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Seasonality mode.
enum SeasonalityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("Auto"),
  custom("Custom");

  static SeasonalityMode fromValue(String value) => switch (value) {
    "Auto" => .auto,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown SeasonalityMode value: $value'),
  };
}
