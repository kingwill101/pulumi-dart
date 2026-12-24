// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_entitlement_approval_workflow_manual_approval_step.dart';

class const GetEntitlementApprovalWorkflowManualApproval({
  /// Optional. Do the approvers need to provide a justification for their actions?
  required final pulumi.Input<bool> requireApproverJustification,

  /// List of approval steps in this workflow. These steps would be followed in the specified order sequentially.
  required final pulumi.Input<
    List<GetEntitlementApprovalWorkflowManualApprovalStep>
  >
  steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireApproverJustification': requireApproverJustification,
      'steps':
          pulumi.Input.mapInputValue<
            List<GetEntitlementApprovalWorkflowManualApprovalStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  GetEntitlementApprovalWorkflowManualApprovalStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireApproverJustification: pulumi.decodeInput(
        map['requireApproverJustification'],
        pulumi.decodeBool,
      ),
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEntitlementApprovalWorkflowManualApprovalStep.fromMap,
        ),
      ),
    );
  }
}
