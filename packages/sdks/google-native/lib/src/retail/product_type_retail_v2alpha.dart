import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of the product. Default to Catalog.product_level_config.ingestion_product_type if unset.
enum ProductTypeRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  primary("PRIMARY"),
  variant("VARIANT"),
  collection("COLLECTION");

  static ProductTypeRetailV2alpha fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PRIMARY" => .primary,
    "VARIANT" => .variant,
    "COLLECTION" => .collection,
    _ => throw ArgumentError('Unknown ProductTypeRetailV2alpha value: $value'),
  };
}
