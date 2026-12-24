import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Agent Pool.
enum AgentPoolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVirtualMachineScaleSets("VirtualMachineScaleSets"),
  valueAvailabilitySet("AvailabilitySet"),
  valueVirtualMachines("VirtualMachines");

  static AgentPoolType fromValue(String value) => switch (value) {
    "VirtualMachineScaleSets" => .valueVirtualMachineScaleSets,
    "AvailabilitySet" => .valueAvailabilitySet,
    "VirtualMachines" => .valueVirtualMachines,
    _ => throw ArgumentError('Unknown AgentPoolType value: $value'),
  };
}
