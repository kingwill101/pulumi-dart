import 'package:pulumi/pulumi.dart' as pulumi;

enum Region(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nYC1("nyc1"),
  nYC2("nyc2"),
  nYC3("nyc3"),
  sGP1("sgp1"),
  lON1("lon1"),
  aMS2("ams2"),
  aMS3("ams3"),
  fRA1("fra1"),
  tOR1("tor1"),
  sFO1("sfo1"),
  sFO2("sfo2"),
  sFO3("sfo3"),
  bLR1("blr1"),
  sYD1("syd1");

  static Region fromValue(String value) => switch (value) {
    "nyc1" => .nYC1,
    "nyc2" => .nYC2,
    "nyc3" => .nYC3,
    "sgp1" => .sGP1,
    "lon1" => .lON1,
    "ams2" => .aMS2,
    "ams3" => .aMS3,
    "fra1" => .fRA1,
    "tor1" => .tOR1,
    "sfo1" => .sFO1,
    "sfo2" => .sFO2,
    "sfo3" => .sFO3,
    "blr1" => .bLR1,
    "syd1" => .sYD1,
    _ => throw ArgumentError('Unknown Region value: $value'),
  };
}
