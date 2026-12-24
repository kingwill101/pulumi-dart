import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to apply for this database. `LicenseIncluded` if you need a license, or `BasePrice` if you have a license and are eligible for the Azure Hybrid Benefit.
enum DatabaseLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLicenseIncluded("LicenseIncluded"),
  valueBasePrice("BasePrice");

  static DatabaseLicenseType fromValue(String value) => switch (value) {
    "LicenseIncluded" => .valueLicenseIncluded,
    "BasePrice" => .valueBasePrice,
    _ => throw ArgumentError('Unknown DatabaseLicenseType value: $value'),
  };
}
