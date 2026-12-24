import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how to handle instances when a node in the group undergoes maintenance. Set to one of: DEFAULT, RESTART_IN_PLACE, or MIGRATE_WITHIN_NODE_GROUP. The default value is DEFAULT. For more information, see Maintenance policies.
enum NodeGroupMaintenancePolicyComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  maintenancePolicyUnspecified("MAINTENANCE_POLICY_UNSPECIFIED"),
  migrateWithinNodeGroup("MIGRATE_WITHIN_NODE_GROUP"),
  restartInPlace("RESTART_IN_PLACE");

  static NodeGroupMaintenancePolicyComputeBeta fromValue(String value) =>
      switch (value) {
        "DEFAULT" => .default_,
        "MAINTENANCE_POLICY_UNSPECIFIED" => .maintenancePolicyUnspecified,
        "MIGRATE_WITHIN_NODE_GROUP" => .migrateWithinNodeGroup,
        "RESTART_IN_PLACE" => .restartInPlace,
        _ => throw ArgumentError(
          'Unknown NodeGroupMaintenancePolicyComputeBeta value: $value',
        ),
      };
}
