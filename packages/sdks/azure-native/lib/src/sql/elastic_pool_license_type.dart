import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to apply for this elastic pool.
enum ElasticPoolLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLicenseIncluded("LicenseIncluded"),
  valueBasePrice("BasePrice");

  static ElasticPoolLicenseType fromValue(String value) => switch (value) {
    "LicenseIncluded" => .valueLicenseIncluded,
    "BasePrice" => .valueBasePrice,
    _ => throw ArgumentError('Unknown ElasticPoolLicenseType value: $value'),
  };
}
