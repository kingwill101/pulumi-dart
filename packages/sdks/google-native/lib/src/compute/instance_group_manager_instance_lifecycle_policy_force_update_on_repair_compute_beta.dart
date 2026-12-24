import 'package:pulumi/pulumi.dart' as pulumi;

/// A bit indicating whether to forcefully apply the group's latest configuration when repairing a VM. Valid options are: - NO (default): If configuration updates are available, they are not forcefully applied during repair. Instead, configuration updates are applied according to the group's update policy. - YES: If configuration updates are available, they are applied during repair.
enum InstanceGroupManagerInstanceLifecyclePolicyForceUpdateOnRepairComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  no("NO"),
  yes("YES");

  static InstanceGroupManagerInstanceLifecyclePolicyForceUpdateOnRepairComputeBeta
  fromValue(String value) => switch (value) {
    "NO" => .no,
    "YES" => .yes,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerInstanceLifecyclePolicyForceUpdateOnRepairComputeBeta value: $value',
    ),
  };
}
