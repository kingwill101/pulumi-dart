// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_tag_product_link_args_doc}
/// The set of arguments for WorkspaceTagProductLink.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_tag_product_link_args_doc}
class const WorkspaceTagProductLinkArgs({
  /// Full resource Id of a product.
  required final pulumi.Input<String> productId,

  /// Tag-product link identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? productLinkId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Tag identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> tagId,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productId': productId,
      'productLinkId': ?productLinkId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tagId': tagId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      productLinkId: pulumi.decodeOptionalInput(
        map['productLinkId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tagId: pulumi.decodeInput(map['tagId'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
