import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server license type.
enum SqlServerLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pAYG("PAYG"),
  aHUB("AHUB"),
  dR("DR");

  static SqlServerLicenseType fromValue(String value) => switch (value) {
    "PAYG" => .pAYG,
    "AHUB" => .aHUB,
    "DR" => .dR,
    _ => throw ArgumentError('Unknown SqlServerLicenseType value: $value'),
  };
}
