// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_workspace_product_policy_args_doc}
/// Arguments for getWorkspaceProductPolicy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_workspace_product_policy_args_doc}
class const GetWorkspaceProductPolicyArgs({
  /// Policy Export Format.
  final pulumi.Input<String?>? format,

  /// The identifier of the Policy.
  required final pulumi.Input<String> policyId,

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
      'format': ?format,
      'policyId': policyId,
      'productId': productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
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
