import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation strategy to follow when determining the VM sizes distribution for Spot VMs.
enum SpotAllocationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  priceCapacityOptimized("PriceCapacityOptimized"),
  lowestPrice("LowestPrice"),
  capacityOptimized("CapacityOptimized");

  static SpotAllocationStrategy fromValue(String value) => switch (value) {
    "PriceCapacityOptimized" => .priceCapacityOptimized,
    "LowestPrice" => .lowestPrice,
    "CapacityOptimized" => .capacityOptimized,
    _ => throw ArgumentError('Unknown SpotAllocationStrategy value: $value'),
  };
}
