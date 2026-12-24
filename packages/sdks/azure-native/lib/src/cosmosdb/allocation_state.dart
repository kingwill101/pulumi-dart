import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation state of the cluster and data center resources. Active implies the virtual machines of the cluster are allocated, deallocated implies virtual machines and resources are deallocated.
enum AllocationState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  deallocated("Deallocated");

  static AllocationState fromValue(String value) => switch (value) {
    "Active" => .active,
    "Deallocated" => .deallocated,
    _ => throw ArgumentError('Unknown AllocationState value: $value'),
  };
}
