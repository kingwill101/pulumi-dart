import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation strategy to follow when determining the VM sizes distribution.
enum AllocationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowestPrice("LowestPrice"),
  capacityOptimized("CapacityOptimized"),
  prioritized("Prioritized");

  static AllocationStrategy fromValue(String value) => switch (value) {
    "LowestPrice" => .lowestPrice,
    "CapacityOptimized" => .capacityOptimized,
    "Prioritized" => .prioritized,
    _ => throw ArgumentError('Unknown AllocationStrategy value: $value'),
  };
}
