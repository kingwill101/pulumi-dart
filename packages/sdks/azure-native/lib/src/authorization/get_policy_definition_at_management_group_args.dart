// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_policy_definition_at_management_group_args_doc}
/// Arguments for getPolicyDefinitionAtManagementGroup.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_policy_definition_at_management_group_args_doc}
class const GetPolicyDefinitionAtManagementGroupArgs({
  /// The ID of the management group.
  required final pulumi.Input<String> managementGroupId,

  /// The name of the policy definition to get.
  required final pulumi.Input<String> policyDefinitionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managementGroupId': managementGroupId,
      'policyDefinitionName': policyDefinitionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managementGroupId: pulumi.decodeInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      policyDefinitionName: pulumi.decodeInput(
        map['policyDefinitionName'],
        pulumi.decodeString,
      ),
    );
  }
}
