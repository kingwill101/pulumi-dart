import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage type for the disk (i.e. Standard, Premium).
enum StorageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  premium("Premium"),
  standardSSD("StandardSSD");

  static StorageType fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Premium" => .premium,
    "StandardSSD" => .standardSSD,
    _ => throw ArgumentError('Unknown StorageType value: $value'),
  };
}
