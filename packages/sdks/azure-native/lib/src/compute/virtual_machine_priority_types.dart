import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the priority for the virtual machines in the scale set. Minimum api-version: 2017-10-30-preview.
enum VirtualMachinePriorityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regular("Regular"),
  low("Low"),
  spot("Spot");

  static VirtualMachinePriorityTypes fromValue(String value) => switch (value) {
    "Regular" => .regular,
    "Low" => .low,
    "Spot" => .spot,
    _ => throw ArgumentError(
      'Unknown VirtualMachinePriorityTypes value: $value',
    ),
  };
}
