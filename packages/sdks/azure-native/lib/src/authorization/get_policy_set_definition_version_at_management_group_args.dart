// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_set_definition_version_at_management_group_args_doc}
/// Arguments for getPolicySetDefinitionVersionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_set_definition_version_at_management_group_args_doc}
class const GetPolicySetDefinitionVersionAtManagementGroupArgs({
  /// Comma-separated list of additional properties to be included in the response. Supported values are 'LatestDefinitionVersion, EffectiveDefinitionVersion'.
  final pulumi.Input<String?>? expand,

  /// The name of the management group. The name is case insensitive.
  required final pulumi.Input<String> managementGroupName,

  /// The policy set definition version.  The format is x.y.z where x is the major version number, y is the minor version number, and z is the patch number
  required final pulumi.Input<String> policyDefinitionVersion,

  /// The name of the policy set definition.
  required final pulumi.Input<String> policySetDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'managementGroupName': managementGroupName,
      'policyDefinitionVersion': policyDefinitionVersion,
      'policySetDefinitionName': policySetDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      managementGroupName: pulumi.decodeInput(
        map['managementGroupName'],
        pulumi.decodeString,
      ),
      policyDefinitionVersion: pulumi.decodeInput(
        map['policyDefinitionVersion'],
        pulumi.decodeString,
      ),
      policySetDefinitionName: pulumi.decodeInput(
        map['policySetDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
