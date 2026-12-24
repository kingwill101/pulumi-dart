import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute type of the cluster which will execute data flow job.
enum DataFlowComputeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeneral("General"),
  valueMemoryOptimized("MemoryOptimized"),
  valueComputeOptimized("ComputeOptimized");

  static DataFlowComputeType fromValue(String value) => switch (value) {
    "General" => .valueGeneral,
    "MemoryOptimized" => .valueMemoryOptimized,
    "ComputeOptimized" => .valueComputeOptimized,
    _ => throw ArgumentError('Unknown DataFlowComputeType value: $value'),
  };
}
