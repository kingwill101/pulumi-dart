// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_retail_v2alpha_get_product_retail_v2alpha_args_doc}
/// Arguments for getProduct.
/// {@endtemplate}
/// {@macro pulumi_retail_v2alpha_get_product_retail_v2alpha_args_doc}
class const GetProductRetailV2alphaArgs({
  required final pulumi.Input<String> branchId,
  required final pulumi.Input<String> catalogId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchId': branchId,
      'catalogId': catalogId,
      'location': location,
      'productId': productId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchId: pulumi.decodeInput(map['branchId'], pulumi.decodeString),
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
