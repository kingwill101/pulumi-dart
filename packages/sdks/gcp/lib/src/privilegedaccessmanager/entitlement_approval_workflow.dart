// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entitlement_approval_workflow_manual_approvals.dart';

class const EntitlementApprovalWorkflow({
  /// A manual approval workflow where users who are designated as approvers need to call the ApproveGrant/DenyGrant APIs for an Grant.
  /// The workflow can consist of multiple serial steps where each step defines who can act as Approver in that step and how many of those users should approve before the workflow moves to the next step.
  /// This can be used to create approval workflows such as
  /// * Require an approval from any user in a group G.
  /// * Require an approval from any k number of users from a Group G.
  /// * Require an approval from any user in a group G and then from a user U. etc.
  /// A single user might be part of `approvers` ACL for multiple steps in this workflow but they can only approve once and that approval will only be considered to satisfy the approval step at which it was granted.
  /// Structure is documented below.
  required final pulumi.Input<EntitlementApprovalWorkflowManualApprovals>
  manualApprovals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualApprovals':
          pulumi.Input.mapInputValue<
            EntitlementApprovalWorkflowManualApprovals,
            Map<String, dynamic>
          >(manualApprovals, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualApprovals: pulumi.decodeObjectInput(
        map['manualApprovals'],
        EntitlementApprovalWorkflowManualApprovals.fromMap,
      ),
    );
  }
}
