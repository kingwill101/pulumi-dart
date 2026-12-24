import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of commitment, which affects the discount rate and the eligible resources. Type MEMORY_OPTIMIZED specifies a commitment that will only apply to memory optimized machines. Type ACCELERATOR_OPTIMIZED specifies a commitment that will only apply to accelerator optimized machines.
enum RegionCommitmentTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  acceleratorOptimized("ACCELERATOR_OPTIMIZED"),
  acceleratorOptimizedA3("ACCELERATOR_OPTIMIZED_A3"),
  computeOptimized("COMPUTE_OPTIMIZED"),
  computeOptimizedC2d("COMPUTE_OPTIMIZED_C2D"),
  computeOptimizedC3("COMPUTE_OPTIMIZED_C3"),
  computeOptimizedC3d("COMPUTE_OPTIMIZED_C3D"),
  computeOptimizedH3("COMPUTE_OPTIMIZED_H3"),
  generalPurpose("GENERAL_PURPOSE"),
  generalPurposeE2("GENERAL_PURPOSE_E2"),
  generalPurposeN2("GENERAL_PURPOSE_N2"),
  generalPurposeN2d("GENERAL_PURPOSE_N2D"),
  generalPurposeT2d("GENERAL_PURPOSE_T2D"),
  graphicsOptimized("GRAPHICS_OPTIMIZED"),
  memoryOptimized("MEMORY_OPTIMIZED"),
  memoryOptimizedM3("MEMORY_OPTIMIZED_M3"),
  typeUnspecified("TYPE_UNSPECIFIED");

  static RegionCommitmentTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "ACCELERATOR_OPTIMIZED" => .acceleratorOptimized,
        "ACCELERATOR_OPTIMIZED_A3" => .acceleratorOptimizedA3,
        "COMPUTE_OPTIMIZED" => .computeOptimized,
        "COMPUTE_OPTIMIZED_C2D" => .computeOptimizedC2d,
        "COMPUTE_OPTIMIZED_C3" => .computeOptimizedC3,
        "COMPUTE_OPTIMIZED_C3D" => .computeOptimizedC3d,
        "COMPUTE_OPTIMIZED_H3" => .computeOptimizedH3,
        "GENERAL_PURPOSE" => .generalPurpose,
        "GENERAL_PURPOSE_E2" => .generalPurposeE2,
        "GENERAL_PURPOSE_N2" => .generalPurposeN2,
        "GENERAL_PURPOSE_N2D" => .generalPurposeN2d,
        "GENERAL_PURPOSE_T2D" => .generalPurposeT2d,
        "GRAPHICS_OPTIMIZED" => .graphicsOptimized,
        "MEMORY_OPTIMIZED" => .memoryOptimized,
        "MEMORY_OPTIMIZED_M3" => .memoryOptimizedM3,
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        _ => throw ArgumentError(
          'Unknown RegionCommitmentTypeComputeBeta value: $value',
        ),
      };
}
