// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing type Purchase meter details.
class const PurchaseMeterDetailsResponse({
  /// Represents billing type.
  /// Expected value is 'Purchase'.
  required final pulumi.Input<String> billingType,

  /// Charging type.
  required final pulumi.Input<String> chargingType,

  /// Billing unit applicable for Pav2 billing.
  required final pulumi.Input<double> multiplier,

  /// Product Id.
  required final pulumi.Input<String> productId,

  /// Sku Id.
  required final pulumi.Input<String> skuId,

  /// Term Id.
  required final pulumi.Input<String> termId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingType': billingType,
      'chargingType': chargingType,
      'multiplier': multiplier,
      'productId': productId,
      'skuId': skuId,
      'termId': termId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingType: pulumi.decodeInput(map['billingType'], pulumi.decodeString),
      chargingType: pulumi.decodeInput(
        map['chargingType'],
        pulumi.decodeString,
      ),
      multiplier: pulumi.decodeInput(map['multiplier'], pulumi.decodeNumber),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      skuId: pulumi.decodeInput(map['skuId'], pulumi.decodeString),
      termId: pulumi.decodeInput(map['termId'], pulumi.decodeString),
    );
  }
}
