// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Exact product price.
class const GoogleCloudRecommendationengineV1beta1ProductCatalogItemExactPrice({
  /// Optional. Display price of the product.
  final pulumi.Input<double?>? displayPrice,

  /// Optional. Price of the product without any discount. If zero, by default set to be the 'displayPrice'.
  final pulumi.Input<double?>? originalPrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayPrice': ?displayPrice,
      'originalPrice': ?originalPrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayPrice: pulumi.decodeOptionalInput(
        map['displayPrice'],
        pulumi.decodeNumber,
      ),
      originalPrice: pulumi.decodeOptionalInput(
        map['originalPrice'],
        pulumi.decodeNumber,
      ),
    );
  }
}
