import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of the catalog. This cannot be changed after the catalog is created. If not provided, defaults to Basic.
enum CatalogTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic");

  static CatalogTier fromValue(String value) => switch (value) {
    "Basic" => .basic,
    _ => throw ArgumentError('Unknown CatalogTier value: $value'),
  };
}
