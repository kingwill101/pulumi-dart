import 'package:pulumi/pulumi.dart' as pulumi;

/// The severity for alerts created by this alert rule.
enum AlertSeverity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHigh("High"),
  valueMedium("Medium"),
  valueLow("Low"),
  valueInformational("Informational");

  static AlertSeverity fromValue(String value) => switch (value) {
    "High" => .valueHigh,
    "Medium" => .valueMedium,
    "Low" => .valueLow,
    "Informational" => .valueInformational,
    _ => throw ArgumentError('Unknown AlertSeverity value: $value'),
  };
}
