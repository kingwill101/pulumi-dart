import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the allocation strategy for the virtual machine scale set based on which the VMs will be allocated.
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
