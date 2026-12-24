// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_approval_workflow_manual_approvals_step.dart';

class const EntitlementApprovalWorkflowManualApprovals({
  /// Optional. Do the approvers need to provide a justification for their actions?
  final pulumi.Input<bool?>? requireApproverJustification,

  /// List of approval steps in this workflow. These steps would be followed in the specified order sequentially.
  /// Structure is documented below.
  required final pulumi.Input<
    List<EntitlementApprovalWorkflowManualApprovalsStep>
  >
  steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireApproverJustification': ?requireApproverJustification,
      'steps':
          pulumi.Input.mapInputValue<
            List<EntitlementApprovalWorkflowManualApprovalsStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  EntitlementApprovalWorkflowManualApprovalsStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireApproverJustification: pulumi.decodeOptionalInput(
        map['requireApproverJustification'],
        pulumi.decodeBool,
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          EntitlementApprovalWorkflowManualApprovalsStep.fromMap,
        ),
      ),
    );
  }
}
