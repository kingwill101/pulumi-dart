// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_product_api_link_args_doc}
/// The set of arguments for WorkspaceProductApiLink.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_product_api_link_args_doc}
class const WorkspaceProductApiLinkArgs({
  /// Full resource Id of an API.
  required final pulumi.Input<String> apiId,

  /// Product-API link identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? apiLinkId,

  /// Product identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> productId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'apiLinkId': ?apiLinkId,
      'productId': productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      apiLinkId: pulumi.decodeOptionalInput(
        map['apiLinkId'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
