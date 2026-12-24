import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Set target lags mode - Auto/Custom
enum TargetLagsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  auto("Auto"),
  custom("Custom");

  static TargetLagsMode fromValue(String value) => switch (value) {
    "Auto" => .auto,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown TargetLagsMode value: $value'),
  };
}
