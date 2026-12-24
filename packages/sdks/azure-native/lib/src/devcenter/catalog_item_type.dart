import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates catalog item types.
enum CatalogItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnvironmentDefinition("EnvironmentDefinition");

  static CatalogItemType fromValue(String value) => switch (value) {
    "EnvironmentDefinition" => .valueEnvironmentDefinition,
    _ => throw ArgumentError('Unknown CatalogItemType value: $value'),
  };
}
