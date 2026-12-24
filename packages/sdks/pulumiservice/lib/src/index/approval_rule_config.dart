// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eligible_approver.dart';

class const ApprovalRuleConfig({
  /// Whether self-approval is allowed.
  required final pulumi.Input<bool> allowSelfApproval,

  /// List of eligible approvers.
  required final pulumi.Input<List<EligibleApprover>> eligibleApprovers,

  /// Number of approvals required.
  required final pulumi.Input<int> numApprovalsRequired,

  /// Whether reapproval is required on changes.
  required final pulumi.Input<bool> requireReapprovalOnChange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSelfApproval': allowSelfApproval,
      'eligibleApprovers':
          pulumi.Input.mapInputValue<
            List<EligibleApprover>,
            List<Map<String, dynamic>>
          >(
            eligibleApprovers,
            (value) =>
                pulumi.Input.encodeList<EligibleApprover, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'numApprovalsRequired': numApprovalsRequired,
      'requireReapprovalOnChange': requireReapprovalOnChange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSelfApproval: pulumi.decodeInput(
        map['allowSelfApproval'],
        pulumi.decodeBool,
      ),
      eligibleApprovers: pulumi.decodeInput(
        map['eligibleApprovers'],
        (value) => pulumi.decodeObjectList(value, EligibleApprover.fromMap),
      ),
      numApprovalsRequired: pulumi.decodeInput(
        map['numApprovalsRequired'],
        pulumi.decodeInt,
      ),
      requireReapprovalOnChange: pulumi.decodeInput(
        map['requireReapprovalOnChange'],
        pulumi.decodeBool,
      ),
    );
  }
}
