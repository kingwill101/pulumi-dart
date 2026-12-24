// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_product_get_product_args_doc}
/// Arguments for getProduct.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_product_get_product_args_doc}
class const GetProductArgs({
  /// The Name of the API Management Service in which this Product exists.
  required final pulumi.Input<String> apiManagementName,

  /// The Identifier for the API Management Product.
  required final pulumi.Input<String> productId,

  /// The Name of the Resource Group in which the API Management Service exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'productId': productId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
