// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_product_api_product_api_args_doc}
/// The set of arguments for ProductApi.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_product_api_product_api_args_doc}
class const ProductApiArgs({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The Name of the API Management API within the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiName,

  /// The ID of the API Management Product within the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> productId,

  /// The name of the Resource Group in which the API Management Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'apiName': apiName,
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
      apiName: pulumi.decodeInput(map['apiName'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
