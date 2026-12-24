import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the particular SKU, e.g. Basic.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueGeneralPurpose("GeneralPurpose"),
  valueMemoryOptimized("MemoryOptimized");

  static SkuTier fromValue(String value) => switch (value) {
    "Basic" => .valueBasic,
    "GeneralPurpose" => .valueGeneralPurpose,
    "MemoryOptimized" => .valueMemoryOptimized,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
