import 'package:pulumi/pulumi.dart' as pulumi;

/// Pod IP Allocation Mode. The IP allocation mode for pods in the agent pool. Must be used with podSubnetId. The default is 'DynamicIndividual'.
enum PodIPAllocationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamicIndividual("DynamicIndividual"),
  valueStaticBlock("StaticBlock");

  static PodIPAllocationMode fromValue(String value) => switch (value) {
    "DynamicIndividual" => .valueDynamicIndividual,
    "StaticBlock" => .valueStaticBlock,
    _ => throw ArgumentError('Unknown PodIPAllocationMode value: $value'),
  };
}
