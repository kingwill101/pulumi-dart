// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details of the Azure plan.
class const AzurePlanResponse({
  /// The ID that uniquely identifies a product.
  final pulumi.Input<String?>? productId,

  /// The sku description.
  final pulumi.Input<String?>? skuDescription,

  /// The ID that uniquely identifies a sku.
  final pulumi.Input<String?>? skuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productId': ?productId,
      'skuDescription': ?skuDescription,
      'skuId': ?skuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      skuDescription: pulumi.decodeOptionalInput(
        map['skuDescription'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeOptionalInput(map['skuId'], pulumi.decodeString),
    );
  }
}
