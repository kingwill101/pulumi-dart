import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Whether the persistent disk should be deleted when the workstation is deleted. Valid values are `DELETE` and `RETAIN`. Defaults to `DELETE`.
enum GceRegionalPersistentDiskReclaimPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  reclaimPolicyUnspecified("RECLAIM_POLICY_UNSPECIFIED"),
  delete("DELETE"),
  retain("RETAIN");

  static GceRegionalPersistentDiskReclaimPolicy fromValue(String value) =>
      switch (value) {
        "RECLAIM_POLICY_UNSPECIFIED" => .reclaimPolicyUnspecified,
        "DELETE" => .delete,
        "RETAIN" => .retain,
        _ => throw ArgumentError(
          'Unknown GceRegionalPersistentDiskReclaimPolicy value: $value',
        ),
      };
}
