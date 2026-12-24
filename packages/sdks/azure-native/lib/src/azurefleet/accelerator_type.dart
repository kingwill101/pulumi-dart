import 'package:pulumi/pulumi.dart' as pulumi;

/// Accelerator types supported by Azure VMs.
enum AcceleratorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gPU("GPU"),
  fPGA("FPGA");

  static AcceleratorType fromValue(String value) => switch (value) {
    "GPU" => .gPU,
    "FPGA" => .fPGA,
    _ => throw ArgumentError('Unknown AcceleratorType value: $value'),
  };
}
