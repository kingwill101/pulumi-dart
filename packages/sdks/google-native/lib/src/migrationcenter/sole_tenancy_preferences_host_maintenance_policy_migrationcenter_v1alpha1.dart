import 'package:pulumi/pulumi.dart' as pulumi;

/// Sole Tenancy nodes maintenance policy.
enum SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  hostMaintenancePolicyUnspecified("HOST_MAINTENANCE_POLICY_UNSPECIFIED"),
  hostMaintenancePolicyDefault("HOST_MAINTENANCE_POLICY_DEFAULT"),
  hostMaintenancePolicyRestartInPlace(
    "HOST_MAINTENANCE_POLICY_RESTART_IN_PLACE",
  ),
  hostMaintenancePolicyMigrateWithinNodeGroup(
    "HOST_MAINTENANCE_POLICY_MIGRATE_WITHIN_NODE_GROUP",
  );

  static SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1
  fromValue(String value) => switch (value) {
    "HOST_MAINTENANCE_POLICY_UNSPECIFIED" => .hostMaintenancePolicyUnspecified,
    "HOST_MAINTENANCE_POLICY_DEFAULT" => .hostMaintenancePolicyDefault,
    "HOST_MAINTENANCE_POLICY_RESTART_IN_PLACE" =>
      .hostMaintenancePolicyRestartInPlace,
    "HOST_MAINTENANCE_POLICY_MIGRATE_WITHIN_NODE_GROUP" =>
      .hostMaintenancePolicyMigrateWithinNodeGroup,
    _ => throw ArgumentError(
      'Unknown SoleTenancyPreferencesHostMaintenancePolicyMigrationcenterV1alpha1 value: $value',
    ),
  };
}
