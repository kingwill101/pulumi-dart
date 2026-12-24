// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetModelAgreementOffersOfferTermDetailUsageBasedPricingTermRateCard({
  /// Description of the price rate.
  required final pulumi.Input<String> description,

  /// Dimension for the price rate.
  required final pulumi.Input<String> dimension,

  /// Single-dimensional rate information.
  required final pulumi.Input<String> price,

  /// Unit associated with the price.
  required final pulumi.Input<String> unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'dimension': dimension,
      'price': price,
      'unit': unit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeString),
      price: pulumi.decodeInput(map['price'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
    );
  }
}
