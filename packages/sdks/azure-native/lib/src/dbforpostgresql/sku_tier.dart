import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of the compute assigned to a server.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  burstable("Burstable"),
  generalPurpose("GeneralPurpose"),
  memoryOptimized("MemoryOptimized");

  static SkuTier fromValue(String value) => switch (value) {
    "Burstable" => .burstable,
    "GeneralPurpose" => .generalPurpose,
    "MemoryOptimized" => .memoryOptimized,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
