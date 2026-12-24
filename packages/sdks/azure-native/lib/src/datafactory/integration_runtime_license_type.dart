import 'package:pulumi/pulumi.dart' as pulumi;

/// License type for bringing your own license scenario.
enum IntegrationRuntimeLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basePrice("BasePrice"),
  licenseIncluded("LicenseIncluded");

  static IntegrationRuntimeLicenseType fromValue(String value) =>
      switch (value) {
        "BasePrice" => .basePrice,
        "LicenseIncluded" => .licenseIncluded,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeLicenseType value: $value',
        ),
      };
}
