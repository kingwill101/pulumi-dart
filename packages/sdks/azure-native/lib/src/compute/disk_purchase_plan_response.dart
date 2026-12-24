// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Used for establishing the purchase context of any 3rd Party artifact through MarketPlace.
class const DiskPurchasePlanResponse({
  /// The plan ID.
  required final pulumi.Input<String> name,

  /// Specifies the product of the image from the marketplace. This is the same value as Offer under the imageReference element.
  required final pulumi.Input<String> product,

  /// The Offer Promotion Code.
  final pulumi.Input<String?>? promotionCode,

  /// The publisher ID.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'promotionCode': ?promotionCode,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
