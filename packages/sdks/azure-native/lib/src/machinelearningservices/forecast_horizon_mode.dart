import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Set forecast horizon value selection mode.
enum ForecastHorizonMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("Auto"),
  custom("Custom");

  static ForecastHorizonMode fromValue(String value) => switch (value) {
    "Auto" => .auto,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown ForecastHorizonMode value: $value'),
  };
}
