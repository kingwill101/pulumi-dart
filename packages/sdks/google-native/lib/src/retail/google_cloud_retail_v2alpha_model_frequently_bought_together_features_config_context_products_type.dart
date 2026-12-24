import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the context of the model when it is used in predict requests. Can only be set for the `frequently-bought-together` type. If it isn't specified, it defaults to MULTIPLE_CONTEXT_PRODUCTS.
enum GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  contextProductsTypeUnspecified("CONTEXT_PRODUCTS_TYPE_UNSPECIFIED"),
  singleContextProduct("SINGLE_CONTEXT_PRODUCT"),
  multipleContextProducts("MULTIPLE_CONTEXT_PRODUCTS");

  static GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType
  fromValue(String value) => switch (value) {
    "CONTEXT_PRODUCTS_TYPE_UNSPECIFIED" => .contextProductsTypeUnspecified,
    "SINGLE_CONTEXT_PRODUCT" => .singleContextProduct,
    "MULTIPLE_CONTEXT_PRODUCTS" => .multipleContextProducts,
    _ => throw ArgumentError(
      'Unknown GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType value: $value',
    ),
  };
}
