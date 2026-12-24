import 'package:pulumi/pulumi.dart' as pulumi;

/// The instance redistribution policy for regional managed instance groups. Valid values are: - PROACTIVE (default): The group attempts to maintain an even distribution of VM instances across zones in the region. - NONE: For non-autoscaled groups, proactive redistribution is disabled.
enum InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  none("NONE"),
  proactive("PROACTIVE");

  static InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta
  fromValue(String value) => switch (value) {
    "NONE" => .none,
    "PROACTIVE" => .proactive,
    _ => throw ArgumentError(
      'Unknown InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta value: $value',
    ),
  };
}
