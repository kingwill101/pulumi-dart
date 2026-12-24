import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of nodes that the Big Data pool provides.
enum NodeSizeFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueMemoryOptimized("MemoryOptimized"),
  valueHardwareAcceleratedFPGA("HardwareAcceleratedFPGA"),
  valueHardwareAcceleratedGPU("HardwareAcceleratedGPU");

  static NodeSizeFamily fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "MemoryOptimized" => .valueMemoryOptimized,
    "HardwareAcceleratedFPGA" => .valueHardwareAcceleratedFPGA,
    "HardwareAcceleratedGPU" => .valueHardwareAcceleratedGPU,
    _ => throw ArgumentError('Unknown NodeSizeFamily value: $value'),
  };
}
