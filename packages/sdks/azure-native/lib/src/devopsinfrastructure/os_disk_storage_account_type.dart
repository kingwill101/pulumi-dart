import 'package:pulumi/pulumi.dart' as pulumi;

/// The Azure SKU name of the machines in the pool.
enum OsDiskStorageAccountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  premium("Premium"),
  standardSSD("StandardSSD");

  static OsDiskStorageAccountType fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Premium" => .premium,
    "StandardSSD" => .standardSSD,
    _ => throw ArgumentError('Unknown OsDiskStorageAccountType value: $value'),
  };
}
