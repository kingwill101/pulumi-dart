// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_trusted_access_role_binding_args_doc}
/// Arguments for getTrustedAccessRoleBinding.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_trusted_access_role_binding_args_doc}
class const GetTrustedAccessRoleBindingArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// The name of trusted access role binding.
  required final pulumi.Input<String> trustedAccessRoleBindingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'trustedAccessRoleBindingName': trustedAccessRoleBindingName,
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
      trustedAccessRoleBindingName: pulumi.decodeInput(
        map['trustedAccessRoleBindingName'],
        pulumi.decodeString,
      ),
    );
  }
}
