// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'catalog_claims_item_response.dart';
import 'market_set_prices_items_response.dart';

/// Custom price properties for a given discount.
class const CustomPricePropertiesResponse({
  /// The billing period of the priceable node. Validation: Optional, Maximum length 128 characters. Only allowed if the availability derived by market, product, sku, and claims has terms and at least one of those terms has a billing period. When specified, termUnits must be specified.
  final pulumi.Input<String?>? billingPeriod,

  /// The set of BigCat claims. Validation: Required. Must contain AgreementType, NationalCloud, and PricingAudience claims. Additionally requires AccessPass claim when creating custom price with action == consume on the pricing instructions.
  required final pulumi.Input<List<CatalogClaimsItemResponse>> catalogClaims,

  /// The catalog instance where the priceable node lives. Validation: Required. No defined format, will vary per team.
  required final pulumi.Input<String> catalogId,

  /// The set of market set prices of the priceable node. Validation: Required. Must contain at least one element.
  required final pulumi.Input<List<MarketSetPricesItemsResponse>>
  marketSetPrices,

  /// Must be present if the market, product, sku, and claims, and optional term information resolves to multiple availabilities that only differ by meter type. Validation: Maximum length 128 characters.
  final pulumi.Input<String?>? meterType,

  /// The type of the priceable node pricing rule. Validation: Required. Supported values are fixedPriceLock, fixedListPrice, and priceCeiling.
  required final pulumi.Input<String> ruleType,

  /// The term units for the priceable node. Validation: Optional, Maximum length 128 characters. Must be present if and only if the availability derived by market, product, sku, and claims has terms.
  final pulumi.Input<String?>? termUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingPeriod': ?billingPeriod,
      'catalogClaims':
          pulumi.Input.mapInputValue<
            List<CatalogClaimsItemResponse>,
            List<Map<String, dynamic>>
          >(
            catalogClaims,
            (value) =>
                pulumi.Input.encodeList<
                  CatalogClaimsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'catalogId': catalogId,
      'marketSetPrices':
          pulumi.Input.mapInputValue<
            List<MarketSetPricesItemsResponse>,
            List<Map<String, dynamic>>
          >(
            marketSetPrices,
            (value) =>
                pulumi.Input.encodeList<
                  MarketSetPricesItemsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'meterType': ?meterType,
      'ruleType': ruleType,
      'termUnits': ?termUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingPeriod: pulumi.decodeOptionalInput(
        map['billingPeriod'],
        pulumi.decodeString,
      ),
      catalogClaims: pulumi.decodeInput(
        map['catalogClaims'],
        (value) =>
            pulumi.decodeObjectList(value, CatalogClaimsItemResponse.fromMap),
      ),
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      marketSetPrices: pulumi.decodeInput(
        map['marketSetPrices'],
        (value) => pulumi.decodeObjectList(
          value,
          MarketSetPricesItemsResponse.fromMap,
        ),
      ),
      meterType: pulumi.decodeOptionalInput(
        map['meterType'],
        pulumi.decodeString,
      ),
      ruleType: pulumi.decodeInput(map['ruleType'], pulumi.decodeString),
      termUnits: pulumi.decodeOptionalInput(
        map['termUnits'],
        pulumi.decodeString,
      ),
    );
  }
}
