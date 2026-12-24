import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines the authorization status of requests.
enum QuickStartTemplateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueHCI("HCI"),
  valueHCIAKS("HCIAKS"),
  valueHCIARCVM("HCIARCVM"),
  valueALL("ALL");

  static QuickStartTemplateType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "HCI" => .valueHCI,
    "HCIAKS" => .valueHCIAKS,
    "HCIARCVM" => .valueHCIARCVM,
    "ALL" => .valueALL,
    _ => throw ArgumentError('Unknown QuickStartTemplateType value: $value'),
  };
}
