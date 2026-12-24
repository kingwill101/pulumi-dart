import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the Azure offer code.
enum AzureOffer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  msazr0003P("MSAZR0003P"),
  msazr0023P("MSAZR0023P"),
  msmcazr0044P("MSMCAZR0044P"),
  msmcazr0059P("MSMCAZR0059P"),
  msmcazr0060P("MSMCAZR0060P"),
  msmcazr0063P("MSMCAZR0063P"),
  msazrusgov0003P("MSAZRUSGOV0003P"),
  eA("EA"),
  savingsPlan1Year("SavingsPlan1Year"),
  savingsPlan3Year("SavingsPlan3Year");

  static AzureOffer fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "MSAZR0003P" => .msazr0003P,
    "MSAZR0023P" => .msazr0023P,
    "MSMCAZR0044P" => .msmcazr0044P,
    "MSMCAZR0059P" => .msmcazr0059P,
    "MSMCAZR0060P" => .msmcazr0060P,
    "MSMCAZR0063P" => .msmcazr0063P,
    "MSAZRUSGOV0003P" => .msazrusgov0003P,
    "EA" => .eA,
    "SavingsPlan1Year" => .savingsPlan1Year,
    "SavingsPlan3Year" => .savingsPlan3Year,
    _ => throw ArgumentError('Unknown AzureOffer value: $value'),
  };
}
