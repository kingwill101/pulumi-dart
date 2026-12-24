// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_product_group_link_args_doc}
/// Arguments for getProductGroupLink.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_product_group_link_args_doc}
class const GetProductGroupLinkArgs({
  /// Product-Group link identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> groupLinkId,

  /// Product identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> productId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupLinkId': groupLinkId,
      'productId': productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupLinkId: pulumi.decodeInput(map['groupLinkId'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
