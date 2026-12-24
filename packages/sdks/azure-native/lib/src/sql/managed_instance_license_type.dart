import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type. Possible values are 'LicenseIncluded' (regular price inclusive of a new SQL license) and 'BasePrice' (discounted AHB price for bringing your own SQL licenses).
enum ManagedInstanceLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLicenseIncluded("LicenseIncluded"),
  valueBasePrice("BasePrice");

  static ManagedInstanceLicenseType fromValue(String value) => switch (value) {
    "LicenseIncluded" => .valueLicenseIncluded,
    "BasePrice" => .valueBasePrice,
    _ => throw ArgumentError(
      'Unknown ManagedInstanceLicenseType value: $value',
    ),
  };
}
