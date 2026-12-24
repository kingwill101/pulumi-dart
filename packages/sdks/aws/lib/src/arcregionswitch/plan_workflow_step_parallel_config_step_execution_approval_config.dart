// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepExecutionApprovalConfig({
  /// ARN of the IAM role for approval.
  required final pulumi.Input<String> approvalRole,

  /// Timeout in minutes for the approval.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRole': approvalRole,
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRole: pulumi.decodeInput(
        map['approvalRole'],
        pulumi.decodeString,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
