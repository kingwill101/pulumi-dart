import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of resource the scheduled action is targeting
enum ResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  virtualMachine("VirtualMachine"),
  virtualMachineScaleSet("VirtualMachineScaleSet");

  static ResourceType fromValue(String value) => switch (value) {
    "VirtualMachine" => .virtualMachine,
    "VirtualMachineScaleSet" => .virtualMachineScaleSet,
    _ => throw ArgumentError('Unknown ResourceType value: $value'),
  };
}
