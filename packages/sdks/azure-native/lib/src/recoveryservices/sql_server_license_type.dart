import 'package:pulumi/pulumi.dart' as pulumi;

/// The SQL Server license type.
enum SqlServerLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNoLicenseType("NoLicenseType"),
  valuePAYG("PAYG"),
  valueAHUB("AHUB");

  static SqlServerLicenseType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "NoLicenseType" => .valueNoLicenseType,
    "PAYG" => .valuePAYG,
    "AHUB" => .valueAHUB,
    _ => throw ArgumentError('Unknown SqlServerLicenseType value: $value'),
  };
}
