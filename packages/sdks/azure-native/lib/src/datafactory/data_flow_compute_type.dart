import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute type of the cluster which will execute data flow job.
enum DataFlowComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  general("General"),
  memoryOptimized("MemoryOptimized"),
  computeOptimized("ComputeOptimized");

  static DataFlowComputeType fromValue(String value) => switch (value) {
    "General" => .general,
    "MemoryOptimized" => .memoryOptimized,
    "ComputeOptimized" => .computeOptimized,
    _ => throw ArgumentError('Unknown DataFlowComputeType value: $value'),
  };
}
