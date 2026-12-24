import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of Virtual Machine.
enum VirtualMachineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regular("Regular"),
  spot("Spot");

  static VirtualMachineType fromValue(String value) => switch (value) {
    "Regular" => .regular,
    "Spot" => .spot,
    _ => throw ArgumentError('Unknown VirtualMachineType value: $value'),
  };
}
