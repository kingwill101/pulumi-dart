import 'package:pulumi/pulumi.dart' as pulumi;

/// Target product for assets using this preference set. Specify either target product or business goal, but not both.
enum VirtualMachinePreferencesTargetProductMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  computeMigrationTargetProductUnspecified(
    "COMPUTE_MIGRATION_TARGET_PRODUCT_UNSPECIFIED",
  ),
  computeMigrationTargetProductComputeEngine(
    "COMPUTE_MIGRATION_TARGET_PRODUCT_COMPUTE_ENGINE",
  ),
  computeMigrationTargetProductVmwareEngine(
    "COMPUTE_MIGRATION_TARGET_PRODUCT_VMWARE_ENGINE",
  ),
  computeMigrationTargetProductSoleTenancy(
    "COMPUTE_MIGRATION_TARGET_PRODUCT_SOLE_TENANCY",
  );

  static VirtualMachinePreferencesTargetProductMigrationcenterV1alpha1
  fromValue(String value) => switch (value) {
    "COMPUTE_MIGRATION_TARGET_PRODUCT_UNSPECIFIED" =>
      .computeMigrationTargetProductUnspecified,
    "COMPUTE_MIGRATION_TARGET_PRODUCT_COMPUTE_ENGINE" =>
      .computeMigrationTargetProductComputeEngine,
    "COMPUTE_MIGRATION_TARGET_PRODUCT_VMWARE_ENGINE" =>
      .computeMigrationTargetProductVmwareEngine,
    "COMPUTE_MIGRATION_TARGET_PRODUCT_SOLE_TENANCY" =>
      .computeMigrationTargetProductSoleTenancy,
    _ => throw ArgumentError(
      'Unknown VirtualMachinePreferencesTargetProductMigrationcenterV1alpha1 value: $value',
    ),
  };
}
