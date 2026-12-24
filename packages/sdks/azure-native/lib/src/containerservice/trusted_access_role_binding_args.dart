// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_trusted_access_role_binding_args_doc}
/// The set of arguments for TrustedAccessRoleBinding.
/// {@endtemplate}
/// {@macro pulumi_containerservice_trusted_access_role_binding_args_doc}
class const TrustedAccessRoleBindingArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// A list of roles to bind, each item is a resource type qualified role name. For example: 'Microsoft.MachineLearningServices/workspaces/reader'.
  required final pulumi.Input<List<String>> roles,

  /// The ARM resource ID of source resource that trusted access is configured for.
  required final pulumi.Input<String> sourceResourceId,

  /// The name of trusted access role binding.
  final pulumi.Input<String?>? trustedAccessRoleBindingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'roles': roles,
      'sourceResourceId': sourceResourceId,
      'trustedAccessRoleBindingName': ?trustedAccessRoleBindingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourceResourceId: pulumi.decodeInput(
        map['sourceResourceId'],
        pulumi.decodeString,
      ),
      trustedAccessRoleBindingName: pulumi.decodeOptionalInput(
        map['trustedAccessRoleBindingName'],
        pulumi.decodeString,
      ),
    );
  }
}
