import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mechanism associated with this scaling policy.
enum ServiceScalingMechanismKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueScalePartitionInstanceCount("ScalePartitionInstanceCount"),
  valueAddRemoveIncrementalNamedPartition("AddRemoveIncrementalNamedPartition");

  static ServiceScalingMechanismKind fromValue(String value) => switch (value) {
    "ScalePartitionInstanceCount" => .valueScalePartitionInstanceCount,
    "AddRemoveIncrementalNamedPartition" =>
      .valueAddRemoveIncrementalNamedPartition,
    _ => throw ArgumentError(
      'Unknown ServiceScalingMechanismKind value: $value',
    ),
  };
}
