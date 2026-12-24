import 'package:pulumi/pulumi.dart' as pulumi;

/// Cpu Manufacturers  supported by Azure VMs.
enum CpuManufacturer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  intel("Intel"),
  aMD("AMD"),
  microsoft("Microsoft"),
  ampere("Ampere");

  static CpuManufacturer fromValue(String value) => switch (value) {
    "Intel" => .intel,
    "AMD" => .aMD,
    "Microsoft" => .microsoft,
    "Ampere" => .ampere,
    _ => throw ArgumentError('Unknown CpuManufacturer value: $value'),
  };
}
