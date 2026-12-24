import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the eviction policy for the Azure Spot virtual machine and Azure Spot scale set. For Azure Spot virtual machines, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2019-03-01. For Azure Spot scale sets, both 'Deallocate' and 'Delete' are supported and the minimum api-version is 2017-10-30-preview.
enum VirtualMachineEvictionPolicyTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deallocate("Deallocate"),
  delete("Delete");

  static VirtualMachineEvictionPolicyTypes fromValue(String value) =>
      switch (value) {
        "Deallocate" => .deallocate,
        "Delete" => .delete,
        _ => throw ArgumentError(
          'Unknown VirtualMachineEvictionPolicyTypes value: $value',
        ),
      };
}
