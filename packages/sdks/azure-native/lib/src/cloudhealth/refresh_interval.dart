import 'package:pulumi/pulumi.dart' as pulumi;

/// Interval in which the signal is being evaluated. Defaults to PT1M (1 minute).
enum RefreshInterval(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pT1M("PT1M"),
  pT5M("PT5M"),
  pT10M("PT10M"),
  pT30M("PT30M"),
  pT1H("PT1H"),
  pT2H("PT2H");

  static RefreshInterval fromValue(String value) => switch (value) {
    "PT1M" => .pT1M,
    "PT5M" => .pT5M,
    "PT10M" => .pT10M,
    "PT30M" => .pT30M,
    "PT1H" => .pT1H,
    "PT2H" => .pT2H,
    _ => throw ArgumentError('Unknown RefreshInterval value: $value'),
  };
}
