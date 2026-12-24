import 'package:pulumi/pulumi.dart' as pulumi;

/// VMCategories defined for Azure VMs.
/// See: https://learn.microsoft.com/en-us/azure/virtual-machines/sizes/overview?tabs=breakdownseries%2Cgeneralsizelist%2Ccomputesizelist%2Cmemorysizelist%2Cstoragesizelist%2Cgpusizelist%2Cfpgasizelist%2Chpcsizelist#general-purpose
enum VMCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  generalPurpose("GeneralPurpose"),
  computeOptimized("ComputeOptimized"),
  memoryOptimized("MemoryOptimized"),
  storageOptimized("StorageOptimized"),
  gpuAccelerated("GpuAccelerated"),
  fpgaAccelerated("FpgaAccelerated"),
  highPerformanceCompute("HighPerformanceCompute");

  static VMCategory fromValue(String value) => switch (value) {
    "GeneralPurpose" => .generalPurpose,
    "ComputeOptimized" => .computeOptimized,
    "MemoryOptimized" => .memoryOptimized,
    "StorageOptimized" => .storageOptimized,
    "GpuAccelerated" => .gpuAccelerated,
    "FpgaAccelerated" => .fpgaAccelerated,
    "HighPerformanceCompute" => .highPerformanceCompute,
    _ => throw ArgumentError('Unknown VMCategory value: $value'),
  };
}
