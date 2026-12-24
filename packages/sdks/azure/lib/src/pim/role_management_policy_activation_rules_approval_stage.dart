// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_management_policy_activation_rules_approval_stage_primary_approver.dart';

class const RoleManagementPolicyActivationRulesApprovalStage({
  /// One or more `primaryApprover` blocks as defined below.
  required final pulumi.Input<
    List<RoleManagementPolicyActivationRulesApprovalStagePrimaryApprover>
  >
  primaryApprovers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'primaryApprovers':
          pulumi.Input.mapInputValue<
            List<
              RoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
            >,
            List<Map<String, dynamic>>
          >(
            primaryApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  RoleManagementPolicyActivationRulesApprovalStagePrimaryApprover,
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
          RoleManagementPolicyActivationRulesApprovalStagePrimaryApprover
              .fromMap,
        ),
      ),
    );
  }
}
