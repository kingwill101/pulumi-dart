// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_recommendationengine_v1beta1_image_response.dart';
import 'google_cloud_recommendationengine_v1beta1_product_catalog_item_exact_price_response.dart';
import 'google_cloud_recommendationengine_v1beta1_product_catalog_item_price_range_response.dart';

/// ProductCatalogItem captures item metadata specific to retail products.
class const GoogleCloudRecommendationengineV1beta1ProductCatalogItemResponse({
  /// Optional. The available quantity of the item.
  required final pulumi.Input<String> availableQuantity,

  /// Optional. Canonical URL directly linking to the item detail page with a length limit of 5 KiB..
  required final pulumi.Input<String> canonicalProductUri,

  /// Optional. A map to pass the costs associated with the product. For example: {"manufacturing": 45.5} The profit of selling this item is computed like so: * If 'exactPrice' is provided, profit = displayPrice - sum(costs) * If 'priceRange' is provided, profit = minPrice - sum(costs)
  required final pulumi.Input<Map<String, String>> costs,

  /// Optional. Only required if the price is set. Currency code for price/costs. Use three-character ISO-4217 code.
  required final pulumi.Input<String> currencyCode,

  /// Optional. The exact product price.
  required final pulumi.Input<
    GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPriceResponse
  >
  exactPrice,

  /// Optional. Product images for the catalog item.
  required final pulumi.Input<
    List<GoogleCloudRecommendationengineV1beta1ImageResponse>
  >
  images,

  /// Optional. The product price range.
  required final pulumi.Input<
    GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRangeResponse
  >
  priceRange,

  /// Optional. Online stock state of the catalog item. Default is `IN_STOCK`.
  required final pulumi.Input<String> stockState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableQuantity': availableQuantity,
      'canonicalProductUri': canonicalProductUri,
      'costs': costs,
      'currencyCode': currencyCode,
      'exactPrice':
          pulumi.Input.mapInputValue<
            GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPriceResponse,
            Map<String, dynamic>
          >(exactPrice, (value) => value.toMap()),
      'images':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRecommendationengineV1beta1ImageResponse>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRecommendationengineV1beta1ImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priceRange':
          pulumi.Input.mapInputValue<
            GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRangeResponse,
            Map<String, dynamic>
          >(priceRange, (value) => value.toMap()),
      'stockState': stockState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableQuantity: pulumi.decodeInput(
        map['availableQuantity'],
        pulumi.decodeString,
      ),
      canonicalProductUri: pulumi.decodeInput(
        map['canonicalProductUri'],
        pulumi.decodeString,
      ),
      costs: pulumi.decodeInput(
        map['costs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      currencyCode: pulumi.decodeInput(
        map['currencyCode'],
        pulumi.decodeString,
      ),
      exactPrice: pulumi.decodeObjectInput(
        map['exactPrice'],
        GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPriceResponse
            .fromMap,
      ),
      images: pulumi.decodeInput(
        map['images'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRecommendationengineV1beta1ImageResponse.fromMap,
        ),
      ),
      priceRange: pulumi.decodeObjectInput(
        map['priceRange'],
        GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRangeResponse
            .fromMap,
      ),
      stockState: pulumi.decodeInput(map['stockState'], pulumi.decodeString),
    );
  }
}
