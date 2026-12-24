// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_product_policy_args_doc}
/// The set of arguments for WorkspaceProductPolicy.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_product_policy_args_doc}
class WorkspaceProductPolicyArgs {
  /// Format of the policyContent.
  final pulumi.Input<dynamic>? format;

  /// The identifier of the Policy.
  final pulumi.Input<String?>? policyId;

  /// Product identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String> productId;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the API Management service.
  final pulumi.Input<String> serviceName;

  /// Contents of the Policy as defined by the format.
  final pulumi.Input<String> value;

  /// Workspace identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String> workspaceId;

  /// Creates a new [WorkspaceProductPolicyArgs].
  /// [format] Format of the policyContent.
  /// [policyId] The identifier of the Policy.
  /// [productId] Product identifier. Must be unique in the current API Management service instance.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [serviceName] The name of the API Management service.
  /// [value] Contents of the Policy as defined by the format.
  /// [workspaceId] Workspace identifier. Must be unique in the current API Management service instance.
  new({
    pulumi.Input<dynamic>? format,
    this.policyId,
    required this.productId,
    required this.resourceGroupName,
    required this.serviceName,
    required this.value,
    required this.workspaceId,
  }) : format = format ?? pulumi.Input.fromValue('xml');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format': ?format,
      'policyId': ?policyId,
      'productId': productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'value': value,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalInput(map['format'], (value) => value),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
