import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type. Possible values are 'LicenseIncluded' (price for SQL license is included) and 'BasePrice' (without SQL license price).
enum InstancePoolLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLicenseIncluded("LicenseIncluded"),
  valueBasePrice("BasePrice");

  static InstancePoolLicenseType fromValue(String value) => switch (value) {
    "LicenseIncluded" => .valueLicenseIncluded,
    "BasePrice" => .valueBasePrice,
    _ => throw ArgumentError('Unknown InstancePoolLicenseType value: $value'),
  };
}
