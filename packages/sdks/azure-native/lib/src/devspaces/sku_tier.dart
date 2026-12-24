import 'package:pulumi/pulumi.dart' as pulumi;

/// The tier of the SKU for Azure Dev Spaces Controller.
enum SkuTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard");

  static SkuTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown SkuTier value: $value'),
  };
}
