import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the savings options.
enum SavingsOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  rI1Year("RI1Year"),
  rI3Year("RI3Year"),
  savingsPlan1Year("SavingsPlan1Year"),
  savingsPlan3Year("SavingsPlan3Year"),
  customAzureOfferCode("CustomAzureOfferCode");

  static SavingsOptions fromValue(String value) => switch (value) {
    "None" => .none,
    "RI1Year" => .rI1Year,
    "RI3Year" => .rI3Year,
    "SavingsPlan1Year" => .savingsPlan1Year,
    "SavingsPlan3Year" => .savingsPlan3Year,
    "CustomAzureOfferCode" => .customAzureOfferCode,
    _ => throw ArgumentError('Unknown SavingsOptions value: $value'),
  };
}
