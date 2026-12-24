import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets azure VM category.
enum AzureVmCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("All"),
  computeOptimized("ComputeOptimized"),
  generalPurpose("GeneralPurpose"),
  gpuOptimized("GpuOptimized"),
  highPerformanceCompute("HighPerformanceCompute"),
  memoryOptimized("MemoryOptimized"),
  storageOptimized("StorageOptimized"),
  isolated("Isolated");

  static AzureVmCategory fromValue(String value) => switch (value) {
    "All" => .all,
    "ComputeOptimized" => .computeOptimized,
    "GeneralPurpose" => .generalPurpose,
    "GpuOptimized" => .gpuOptimized,
    "HighPerformanceCompute" => .highPerformanceCompute,
    "MemoryOptimized" => .memoryOptimized,
    "StorageOptimized" => .storageOptimized,
    "Isolated" => .isolated,
    _ => throw ArgumentError('Unknown AzureVmCategory value: $value'),
  };
}
