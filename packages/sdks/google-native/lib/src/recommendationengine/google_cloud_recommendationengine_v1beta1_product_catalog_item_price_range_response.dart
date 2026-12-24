// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Product price range when there are a range of prices for different variations of the same product.
class const GoogleCloudRecommendationengineV1beta1ProductCatalogItemPriceRangeResponse({
  /// The maximum product price.
  required final pulumi.Input<double> max,

  /// The minimum product price.
  required final pulumi.Input<double> min,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'max': max, 'min': min};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      max: pulumi.decodeInput(map['max'], pulumi.decodeNumber),
      min: pulumi.decodeInput(map['min'], pulumi.decodeNumber),
    );
  }
}
