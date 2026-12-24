import 'package:pulumi/pulumi.dart' as pulumi;

enum ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  doNotRetroactivelyApply("DO_NOT_RETROACTIVELY_APPLY"),
  retroactivelyApply("RETROACTIVELY_APPLY"),
  unspecifiedOnPolicySwitch("UNSPECIFIED_ON_POLICY_SWITCH");

  static ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch
  fromValue(String value) => switch (value) {
    "DO_NOT_RETROACTIVELY_APPLY" => .doNotRetroactivelyApply,
    "RETROACTIVELY_APPLY" => .retroactivelyApply,
    "UNSPECIFIED_ON_POLICY_SWITCH" => .unspecifiedOnPolicySwitch,
    _ => throw ArgumentError(
      'Unknown ResourcePolicySnapshotSchedulePolicyRetentionPolicyOnPolicySwitch value: $value',
    ),
  };
}
