import 'package:pulumi/pulumi.dart' as pulumi;

/// They inventory type.
enum InventoryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloud("Cloud"),
  valueVirtualNetwork("VirtualNetwork"),
  valueVirtualMachineTemplate("VirtualMachineTemplate"),
  valueVirtualMachine("VirtualMachine");

  static InventoryType fromValue(String value) => switch (value) {
    "Cloud" => .valueCloud,
    "VirtualNetwork" => .valueVirtualNetwork,
    "VirtualMachineTemplate" => .valueVirtualMachineTemplate,
    "VirtualMachine" => .valueVirtualMachine,
    _ => throw ArgumentError('Unknown InventoryType value: $value'),
  };
}
