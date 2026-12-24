// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conditions_item_response.dart';
import 'custom_price_properties_response.dart';
import 'price_guarantee_properties_response.dart';

/// Discount type properties including product family name, product id, sku, and custom price properties. Allows multiple entries in marketSetPrices.
class const DiscountCustomPriceMultiCurrencyResponse({
  /// The customer action on which the discount is applied. Supported values are Purchase, Consume, and Renew. Validation: Required, one of supported values.
  required final pulumi.Input<String> applyDiscountOn,

  /// Array of conditions for the discount. Validation: Optional. Maximum length is 1000.
  final pulumi.Input<List<ConditionsItemResponse>?>? conditions,

  /// Custom price properties for a given discount.
  final pulumi.Input<CustomPricePropertiesResponse?>? customPriceProperties,

  /// The discount combination rule when there are multiple applicable custom prices. Validation: Required. Supported values are Stackable and BestOf.
  final pulumi.Input<String?>? discountCombinationRule,

  /// Discount percentage provided for the customer. Validation: Required unless this is a price rule.
  final pulumi.Input<double?>? discountPercentage,

  /// Defines the type of discount. Supported values are ProductFamily, Product, Sku, CustomPrice, and CustomPriceMultiCurrency.
  /// Expected value is 'CustomPriceMultiCurrency'.
  required final pulumi.Input<String> discountType,

  /// Set only in price guarantee scenario.
  final pulumi.Input<PriceGuaranteePropertiesResponse?>?
  priceGuaranteeProperties,

  /// Product family for which the discount is given. Validation: Optional
  final pulumi.Input<String?>? productFamilyName,

  /// Product ID for which the discount is given. Validation: Optional. No specific format, example: DZH318Z09V6F
  final pulumi.Input<String?>? productId,

  /// ResourceSku for the given discount. Validation: Optional.
  final pulumi.Input<String?>? skuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applyDiscountOn': applyDiscountOn,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionsItemResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionsItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customPriceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            CustomPricePropertiesResponse,
            Map<String, dynamic>
          >(customPriceProperties, (value) => value.toMap()),
      'discountCombinationRule': ?discountCombinationRule,
      'discountPercentage': ?discountPercentage,
      'discountType': discountType,
      'priceGuaranteeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            PriceGuaranteePropertiesResponse,
            Map<String, dynamic>
          >(priceGuaranteeProperties, (value) => value.toMap()),
      'productFamilyName': ?productFamilyName,
      'productId': ?productId,
      'skuId': ?skuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applyDiscountOn: pulumi.decodeInput(
        map['applyDiscountOn'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, ConditionsItemResponse.fromMap),
      ),
      customPriceProperties: pulumi.decodeOptionalObjectInput(
        map['customPriceProperties'],
        CustomPricePropertiesResponse.fromMap,
      ),
      discountCombinationRule: pulumi.decodeOptionalInput(
        map['discountCombinationRule'],
        pulumi.decodeString,
      ),
      discountPercentage: pulumi.decodeOptionalInput(
        map['discountPercentage'],
        pulumi.decodeNumber,
      ),
      discountType: pulumi.decodeInput(
        map['discountType'],
        pulumi.decodeString,
      ),
      priceGuaranteeProperties: pulumi.decodeOptionalObjectInput(
        map['priceGuaranteeProperties'],
        PriceGuaranteePropertiesResponse.fromMap,
      ),
      productFamilyName: pulumi.decodeOptionalInput(
        map['productFamilyName'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
    );
  }
}
