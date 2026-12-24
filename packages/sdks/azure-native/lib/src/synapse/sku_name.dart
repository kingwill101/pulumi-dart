import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU name.
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueComputeOptimized("Compute optimized"),
  valueStorageOptimized("Storage optimized");

  static SkuName fromValue(String value) => switch (value) {
    "Compute optimized" => .valueComputeOptimized,
    "Storage optimized" => .valueStorageOptimized,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
