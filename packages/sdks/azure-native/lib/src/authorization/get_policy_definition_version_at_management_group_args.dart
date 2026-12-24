// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_definition_version_at_management_group_args_doc}
/// Arguments for getPolicyDefinitionVersionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_definition_version_at_management_group_args_doc}
class const GetPolicyDefinitionVersionAtManagementGroupArgs({
  /// The name of the management group. The name is case insensitive.
  required final pulumi.Input<String> managementGroupName,

  /// The name of the policy definition.
  required final pulumi.Input<String> policyDefinitionName,

  /// The policy definition version.  The format is x.y.z where x is the major version number, y is the minor version number, and z is the patch number
  required final pulumi.Input<String> policyDefinitionVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupName': managementGroupName,
      'policyDefinitionName': policyDefinitionName,
      'policyDefinitionVersion': policyDefinitionVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupName: pulumi.decodeInput(
        map['managementGroupName'],
        pulumi.decodeString,
      ),
      policyDefinitionName: pulumi.decodeInput(
        map['policyDefinitionName'],
        pulumi.decodeString,
      ),
      policyDefinitionVersion: pulumi.decodeInput(
        map['policyDefinitionVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
