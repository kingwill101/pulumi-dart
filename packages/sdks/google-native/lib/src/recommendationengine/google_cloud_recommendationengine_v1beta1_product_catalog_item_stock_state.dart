import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Online stock state of the catalog item. Default is `IN_STOCK`.
enum GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stockStateUnspecified("STOCK_STATE_UNSPECIFIED"),
  inStock("IN_STOCK"),
  outOfStock("OUT_OF_STOCK"),
  preorder("PREORDER"),
  backorder("BACKORDER");

  static GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState
  fromValue(String value) => switch (value) {
    "STOCK_STATE_UNSPECIFIED" => .stockStateUnspecified,
    "IN_STOCK" => .inStock,
    "OUT_OF_STOCK" => .outOfStock,
    "PREORDER" => .preorder,
    "BACKORDER" => .backorder,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState value: $value',
    ),
  };
}
