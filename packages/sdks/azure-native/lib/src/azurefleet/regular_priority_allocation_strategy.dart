import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation strategy to follow when determining the VM sizes distribution for Regular VMs.
enum RegularPriorityAllocationStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  lowestPrice("LowestPrice"),
  prioritized("Prioritized");

  static RegularPriorityAllocationStrategy fromValue(String value) =>
      switch (value) {
        "LowestPrice" => .lowestPrice,
        "Prioritized" => .prioritized,
        _ => throw ArgumentError(
          'Unknown RegularPriorityAllocationStrategy value: $value',
        ),
      };
}
