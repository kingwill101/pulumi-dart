// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recommendationengine_v1beta1_image.dart';
import 'google_cloud_recommendationengine_v1beta1_product_catalog_item_exact_price.dart';
import 'google_cloud_recommendationengine_v1beta1_product_catalog_item_price_range.dart';
import 'google_cloud_recommendationengine_v1beta1_product_catalog_item_stock_state.dart';

/// ProductCatalogItem captures item metadata specific to retail products.
class const GoogleCloudRecommendationengineV1beta1ProductCatalogItem({
  /// Optional. The available quantity of the item.
  final pulumi.Input<String?>? availableQuantity,

  /// Optional. Canonical URL directly linking to the item detail page with a length limit of 5 KiB..
  final pulumi.Input<String?>? canonicalProductUri,

  /// Optional. A map to pass the costs associated with the product. For example: {"manufacturing": 45.5} The profit of selling this item is computed like so: * If 'exactPrice' is provided, profit = displayPrice - sum(costs) * If 'priceRange' is provided, profit = minPrice - sum(costs)
  final pulumi.Input<Map<String, String>?>? costs,

  /// Optional. Only required if the price is set. Currency code for price/costs. Use three-character ISO-4217 code.
  final pulumi.Input<String?>? currencyCode,

  /// Optional. The exact product price.
  final pulumi.Input<
    GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPrice?
  >?
  exactPrice,

  /// Optional. Product images for the catalog item.
  final pulumi.Input<List<GoogleCloudRecommendationengineV1beta1Image>?>?
  images,

  /// Optional. The product price range.
  final pulumi.Input<
    GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRange?
  >?
  priceRange,

  /// Optional. Online stock state of the catalog item. Default is `IN_STOCK`.
  final pulumi.Input<
    GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState?
  >?
  stockState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableQuantity': ?availableQuantity,
      'canonicalProductUri': ?canonicalProductUri,
      'costs': ?costs,
      'currencyCode': ?currencyCode,
      'exactPrice':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPrice,
            Map<String, dynamic>
          >(exactPrice, (value) => value.toMap()),
      'images':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudRecommendationengineV1beta1Image>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRecommendationengineV1beta1Image,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priceRange':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRange,
            Map<String, dynamic>
          >(priceRange, (value) => value.toMap()),
      'stockState':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState,
            String
          >(stockState, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableQuantity: pulumi.decodeOptionalInput(
        map['availableQuantity'],
        pulumi.decodeString,
      ),
      canonicalProductUri: pulumi.decodeOptionalInput(
        map['canonicalProductUri'],
        pulumi.decodeString,
      ),
      costs: pulumi.decodeOptionalInput(
        map['costs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      currencyCode: pulumi.decodeOptionalInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      exactPrice: pulumi.decodeOptionalObjectInput(
        map['exactPrice'],
        GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPrice
            .fromMap,
      ),
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRecommendationengineV1beta1Image.fromMap,
        ),
      ),
      priceRange: pulumi.decodeOptionalObjectInput(
        map['priceRange'],
        GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRange
            .fromMap,
      ),
      stockState: pulumi.decodeEnumOptionalInput(
        map['stockState'],
        GoogleCloudRecommendationengineV1beta1ProductCatalogItemStockState
            .fromValue,
      ),
    );
  }
}
