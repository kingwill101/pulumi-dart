// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_price_info_response.dart';

/// The inventory information at a place (e.g. a store) identified by a place ID.
class const GoogleCloudRetailV2alphaLocalInventoryResponse({
  /// Additional local inventory attributes, for example, store name, promotion tags, etc. This field needs to pass all below criteria, otherwise an INVALID_ARGUMENT error is returned: * At most 30 attributes are allowed. * The key must be a UTF-8 encoded string with a length limit of 32 characters. * The key must match the pattern: `a-zA-Z0-9*`. For example, key0LikeThis or KEY_1_LIKE_THIS. * The attribute values must be of the same type (text or number). * Only 1 value is allowed for each attribute. * For text values, the length limit is 256 UTF-8 characters. * The attribute does not support search. The `searchable` field should be unset or set to false. * The max summed total bytes of custom attribute keys and values per product is 5MiB.
  required final pulumi.Input<Map<String, String>> attributes,

  /// Input only. Supported fulfillment types. Valid fulfillment type values include commonly used types (such as pickup in store and same day delivery), and custom types. Customers have to map custom types to their display names before rendering UI. Supported values: * "pickup-in-store" * "ship-to-store" * "same-day-delivery" * "next-day-delivery" * "custom-type-1" * "custom-type-2" * "custom-type-3" * "custom-type-4" * "custom-type-5" If this field is set to an invalid value other than these, an INVALID_ARGUMENT error is returned. All the elements must be distinct. Otherwise, an INVALID_ARGUMENT error is returned.
  required final pulumi.Input<List<String>> fulfillmentTypes,

  /// The place ID for the current set of inventory information.
  required final pulumi.Input<String> placeId,

  /// Product price and cost information. Google Merchant Center property [price](https://support.google.com/merchants/answer/6324371).
  required final pulumi.Input<GoogleCloudRetailV2alphaPriceInfoResponse>
  priceInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': attributes,
      'fulfillmentTypes': fulfillmentTypes,
      'placeId': placeId,
      'priceInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2alphaPriceInfoResponse,
            Map<String, dynamic>
          >(priceInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      fulfillmentTypes: pulumi.decodeInput(
        map['fulfillmentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      placeId: pulumi.decodeInput(map['placeId'], pulumi.decodeString),
      priceInfo: pulumi.decodeObjectInput(
        map['priceInfo'],
        GoogleCloudRetailV2alphaPriceInfoResponse.fromMap,
      ),
    );
  }
}
