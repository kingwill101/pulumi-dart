// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exact product price.
class const GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPriceResponse({
  /// Optional. Display price of the product.
  required final pulumi.Input<double> displayPrice,

  /// Optional. Price of the product without any discount. If zero, by default set to be the 'displayPrice'.
  required final pulumi.Input<double> originalPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayPrice': displayPrice,
      'originalPrice': originalPrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayPrice: pulumi.decodeInput(
        map['displayPrice'],
        pulumi.decodeNumber,
      ),
      originalPrice: pulumi.decodeInput(
        map['originalPrice'],
        pulumi.decodeNumber,
      ),
    );
  }
}
