import 'package:pulumi/pulumi.dart' as pulumi;

/// They inventory type.
enum InventoryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueResourcePool("ResourcePool"),
  valueVirtualMachine("VirtualMachine"),
  valueVirtualMachineTemplate("VirtualMachineTemplate"),
  valueVirtualNetwork("VirtualNetwork"),
  valueCluster("Cluster"),
  valueDatastore("Datastore"),
  valueHost("Host");

  static InventoryType fromValue(String value) => switch (value) {
    "ResourcePool" => .valueResourcePool,
    "VirtualMachine" => .valueVirtualMachine,
    "VirtualMachineTemplate" => .valueVirtualMachineTemplate,
    "VirtualNetwork" => .valueVirtualNetwork,
    "Cluster" => .valueCluster,
    "Datastore" => .valueDatastore,
    "Host" => .valueHost,
    _ => throw ArgumentError('Unknown InventoryType value: $value'),
  };
}
