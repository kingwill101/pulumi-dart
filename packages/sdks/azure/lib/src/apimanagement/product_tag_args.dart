// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_product_tag_product_tag_args_doc}
/// The set of arguments for ProductTag.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_product_tag_product_tag_args_doc}
class const ProductTagArgs({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The name of the API Management product. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementProductId,

  /// The name which should be used for this API Management Tag. Changing this forces a new API Management Tag to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group in which the API Management Service should be exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'apiManagementProductId': apiManagementProductId,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      apiManagementProductId: pulumi.decodeInput(
        map['apiManagementProductId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
