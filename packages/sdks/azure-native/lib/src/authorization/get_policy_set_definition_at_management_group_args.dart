// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_set_definition_at_management_group_args_doc}
/// Arguments for getPolicySetDefinitionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_set_definition_at_management_group_args_doc}
class const GetPolicySetDefinitionAtManagementGroupArgs({
  /// Comma-separated list of additional properties to be included in the response. Supported values are 'LatestDefinitionVersion, EffectiveDefinitionVersion'.
  final pulumi.Input<String?>? expand,

  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

  /// The name of the policy set definition to get.
  required final pulumi.Input<String> policySetDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'managementGroupId': managementGroupId,
      'policySetDefinitionName': policySetDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      policySetDefinitionName: pulumi.decodeInput(
        map['policySetDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
