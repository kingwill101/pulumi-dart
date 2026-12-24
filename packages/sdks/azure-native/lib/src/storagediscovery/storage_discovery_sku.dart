import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage discovery sku
enum StorageDiscoverySku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  free("Free");

  static StorageDiscoverySku fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Free" => .free,
    _ => throw ArgumentError('Unknown StorageDiscoverySku value: $value'),
  };
}
