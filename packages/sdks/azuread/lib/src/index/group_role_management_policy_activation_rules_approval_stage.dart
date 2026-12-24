// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_role_management_policy_activation_rules_approval_stage_primary_approver.dart';

class const GroupRoleManagementPolicyActivationRulesApprovalStage({
  /// The IDs of the users or groups who can approve the activation
  required final pulumi.Input<
    List<GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover>
  >
  primaryApprovers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryApprovers':
          pulumi.Input.mapInputValue<
            List<
              GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
            >,
            List<Map<String, dynamic>>
          >(
            primaryApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryApprovers: pulumi.decodeInput(
        map['primaryApprovers'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupRoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
              .fromMap,
        ),
      ),
    );
  }
}
