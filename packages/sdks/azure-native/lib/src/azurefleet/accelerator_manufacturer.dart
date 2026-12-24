import 'package:pulumi/pulumi.dart' as pulumi;

/// Accelerator manufacturers supported by Azure VMs.
enum AcceleratorManufacturer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aMD("AMD"),
  nvidia("Nvidia"),
  xilinx("Xilinx");

  static AcceleratorManufacturer fromValue(String value) => switch (value) {
    "AMD" => .aMD,
    "Nvidia" => .nvidia,
    "Xilinx" => .xilinx,
    _ => throw ArgumentError('Unknown AcceleratorManufacturer value: $value'),
  };
}
