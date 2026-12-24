import 'package:pulumi/pulumi.dart' as pulumi;

/// License type for bringing your own license scenario.
enum IntegrationRuntimeLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasePrice("BasePrice"),
  valueLicenseIncluded("LicenseIncluded");

  static IntegrationRuntimeLicenseType fromValue(String value) =>
      switch (value) {
        "BasePrice" => .valueBasePrice,
        "LicenseIncluded" => .valueLicenseIncluded,
        _ => throw ArgumentError(
          'Unknown IntegrationRuntimeLicenseType value: $value',
        ),
      };
}
