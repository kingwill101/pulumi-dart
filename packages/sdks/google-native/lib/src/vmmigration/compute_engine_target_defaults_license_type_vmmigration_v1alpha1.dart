import 'package:pulumi/pulumi.dart' as pulumi;

/// The license type to use in OS adaptation.
enum ComputeEngineTargetDefaultsLicenseTypeVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  computeEngineLicenseTypeDefault("COMPUTE_ENGINE_LICENSE_TYPE_DEFAULT"),
  computeEngineLicenseTypePayg("COMPUTE_ENGINE_LICENSE_TYPE_PAYG"),
  computeEngineLicenseTypeByol("COMPUTE_ENGINE_LICENSE_TYPE_BYOL");

  static ComputeEngineTargetDefaultsLicenseTypeVmmigrationV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "COMPUTE_ENGINE_LICENSE_TYPE_DEFAULT" => .computeEngineLicenseTypeDefault,
    "COMPUTE_ENGINE_LICENSE_TYPE_PAYG" => .computeEngineLicenseTypePayg,
    "COMPUTE_ENGINE_LICENSE_TYPE_BYOL" => .computeEngineLicenseTypeByol,
    _ => throw ArgumentError(
      'Unknown ComputeEngineTargetDefaultsLicenseTypeVmmigrationV1alpha1 value: $value',
    ),
  };
}
