import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the type of discount. Supported values are ProductFamily, Product, Sku, CustomPrice, and CustomPriceMultiCurrency.
enum DiscountType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  productFamily("ProductFamily"),
  product("Product"),
  sku("Sku"),
  customPrice("CustomPrice"),
  customPriceMultiCurrency("CustomPriceMultiCurrency");

  static DiscountType fromValue(String value) => switch (value) {
    "ProductFamily" => .productFamily,
    "Product" => .product,
    "Sku" => .sku,
    "CustomPrice" => .customPrice,
    "CustomPriceMultiCurrency" => .customPriceMultiCurrency,
    _ => throw ArgumentError('Unknown DiscountType value: $value'),
  };
}
