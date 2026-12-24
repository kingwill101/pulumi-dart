import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Defines the behavior for handling the situation where cluster-scoped resources being restored already exist in the target cluster. This MUST be set to a value other than CLUSTER_RESOURCE_CONFLICT_POLICY_UNSPECIFIED if cluster_resource_restore_scope is not empty.
enum RestoreConfigClusterResourceConflictPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  clusterResourceConflictPolicyUnspecified(
    "CLUSTER_RESOURCE_CONFLICT_POLICY_UNSPECIFIED",
  ),
  useExistingVersion("USE_EXISTING_VERSION"),
  useBackupVersion("USE_BACKUP_VERSION");

  static RestoreConfigClusterResourceConflictPolicy fromValue(String value) =>
      switch (value) {
        "CLUSTER_RESOURCE_CONFLICT_POLICY_UNSPECIFIED" =>
          .clusterResourceConflictPolicyUnspecified,
        "USE_EXISTING_VERSION" => .useExistingVersion,
        "USE_BACKUP_VERSION" => .useBackupVersion,
        _ => throw ArgumentError(
          'Unknown RestoreConfigClusterResourceConflictPolicy value: $value',
        ),
      };
}
