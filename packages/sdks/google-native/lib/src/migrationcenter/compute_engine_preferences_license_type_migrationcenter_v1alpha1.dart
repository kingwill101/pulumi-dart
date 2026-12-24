import 'package:pulumi/pulumi.dart' as pulumi;

/// License type to consider when calculating costs for virtual machine insights and recommendations. If unspecified, costs are calculated based on the default licensing plan.
enum ComputeEnginePreferencesLicenseTypeMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  licenseTypeUnspecified("LICENSE_TYPE_UNSPECIFIED"),
  licenseTypeDefault("LICENSE_TYPE_DEFAULT"),
  licenseTypeBringYourOwnLicense("LICENSE_TYPE_BRING_YOUR_OWN_LICENSE");

  static ComputeEnginePreferencesLicenseTypeMigrationcenterV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "LICENSE_TYPE_UNSPECIFIED" => .licenseTypeUnspecified,
    "LICENSE_TYPE_DEFAULT" => .licenseTypeDefault,
    "LICENSE_TYPE_BRING_YOUR_OWN_LICENSE" => .licenseTypeBringYourOwnLicense,
    _ => throw ArgumentError(
      'Unknown ComputeEnginePreferencesLicenseTypeMigrationcenterV1alpha1 value: $value',
    ),
  };
}
