import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to apply for this managed instance.
enum ArcSqlManagedInstanceLicenseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasePrice("BasePrice"),
  valueLicenseIncluded("LicenseIncluded"),
  valueDisasterRecovery("DisasterRecovery");

  static ArcSqlManagedInstanceLicenseType fromValue(String value) =>
      switch (value) {
        "BasePrice" => .valueBasePrice,
        "LicenseIncluded" => .valueLicenseIncluded,
        "DisasterRecovery" => .valueDisasterRecovery,
        _ => throw ArgumentError(
          'Unknown ArcSqlManagedInstanceLicenseType value: $value',
        ),
      };
}
