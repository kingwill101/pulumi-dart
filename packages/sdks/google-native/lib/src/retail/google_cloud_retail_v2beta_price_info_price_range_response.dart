// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2beta_interval_response.dart';

/// The price range of all variant Product having the same Product.primary_product_id.
class const GoogleCloudRetailV2betaPriceInfoPriceRangeResponse({
  /// The inclusive Product.pricing_info.original_price internal of all variant Product having the same Product.primary_product_id.
  required final pulumi.Input<GoogleCloudRetailV2betaIntervalResponse>
  originalPrice,

  /// The inclusive Product.pricing_info.price interval of all variant Product having the same Product.primary_product_id.
  required final pulumi.Input<GoogleCloudRetailV2betaIntervalResponse> price,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originalPrice':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaIntervalResponse,
            Map<String, dynamic>
          >(originalPrice, (value) => value.toMap()),
      'price':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaIntervalResponse,
            Map<String, dynamic>
          >(price, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originalPrice: pulumi.decodeObjectInput(
        map['originalPrice'],
        GoogleCloudRetailV2betaIntervalResponse.fromMap,
      ),
      price: pulumi.decodeObjectInput(
        map['price'],
        GoogleCloudRetailV2betaIntervalResponse.fromMap,
      ),
    );
  }
}
