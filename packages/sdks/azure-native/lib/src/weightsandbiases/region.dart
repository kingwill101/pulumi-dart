import 'package:pulumi/pulumi.dart' as pulumi;

/// The region of the instance
enum Region(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eastus("eastus"),
  centralus("centralus"),
  westus("westus"),
  westeurope("westeurope"),
  japaneast("japaneast"),
  koreacentral("koreacentral");

  static Region fromValue(String value) => switch (value) {
    "eastus" => .eastus,
    "centralus" => .centralus,
    "westus" => .westus,
    "westeurope" => .westeurope,
    "japaneast" => .japaneast,
    "koreacentral" => .koreacentral,
    _ => throw ArgumentError('Unknown Region value: $value'),
  };
}
