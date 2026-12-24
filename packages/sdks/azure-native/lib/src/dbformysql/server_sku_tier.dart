import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the particular SKU, e.g. GeneralPurpose.
enum ServerSkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBurstable("Burstable"),
  valueGeneralPurpose("GeneralPurpose"),
  valueMemoryOptimized("MemoryOptimized");

  static ServerSkuTier fromValue(String value) => switch (value) {
    "Burstable" => .valueBurstable,
    "GeneralPurpose" => .valueGeneralPurpose,
    "MemoryOptimized" => .valueMemoryOptimized,
    _ => throw ArgumentError('Unknown ServerSkuTier value: $value'),
  };
}
