// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlement_approval_workflow_manual_approval_step_approver.dart';

class const GetEntitlementApprovalWorkflowManualApprovalStep({
  /// How many users from the above list need to approve.
  /// If there are not enough distinct users in the list above then the workflow
  /// will indefinitely block. Should always be greater than 0. Currently 1 is the only
  /// supported value.
  required final pulumi.Input<int> approvalsNeeded,

  /// Optional. Additional email addresses to be notified when a grant is pending approval.
  required final pulumi.Input<List<String>> approverEmailRecipients,

  /// The potential set of approvers in this step. This list should contain at only one entry.
  required final pulumi.Input<
    List<GetEntitlementApprovalWorkflowManualApprovalStepApprover>
  >
  approvers,

  /// Output Only. The ID of the approval step.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalsNeeded': approvalsNeeded,
      'approverEmailRecipients': approverEmailRecipients,
      'approvers':
          pulumi.Input.mapInputValue<
            List<GetEntitlementApprovalWorkflowManualApprovalStepApprover>,
            List<Map<String, dynamic>>
          >(
            approvers,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementApprovalWorkflowManualApprovalStepApprover,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalsNeeded: pulumi.decodeInput(
        map['approvalsNeeded'],
        pulumi.decodeInt,
      ),
      approverEmailRecipients: pulumi.decodeInput(
        map['approverEmailRecipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      approvers: pulumi.decodeInput(
        map['approvers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementApprovalWorkflowManualApprovalStepApprover.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
