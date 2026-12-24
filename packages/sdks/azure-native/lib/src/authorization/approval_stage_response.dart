// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_set_response.dart';

/// The approval stage.
class const ApprovalStageResponse({
  /// The time in days when approval request would be timed out
  final pulumi.Input<int?>? approvalStageTimeOutInDays,

  /// The escalation approver of the request.
  final pulumi.Input<List<UserSetResponse>?>? escalationApprovers,

  /// The time in minutes when the approval request would be escalated if the primary approver does not approve
  final pulumi.Input<int?>? escalationTimeInMinutes,

  /// Determines whether approver need to provide justification for his decision.
  final pulumi.Input<bool?>? isApproverJustificationRequired,

  /// The value determine whether escalation feature is enabled.
  final pulumi.Input<bool?>? isEscalationEnabled,

  /// The primary approver of the request.
  final pulumi.Input<List<UserSetResponse>?>? primaryApprovers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalStageTimeOutInDays': ?approvalStageTimeOutInDays,
      'escalationApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSetResponse>,
            List<Map<String, dynamic>>
          >(
            escalationApprovers,
            (value) =>
                pulumi.Input.encodeList<UserSetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'escalationTimeInMinutes': ?escalationTimeInMinutes,
      'isApproverJustificationRequired': ?isApproverJustificationRequired,
      'isEscalationEnabled': ?isEscalationEnabled,
      'primaryApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserSetResponse>,
            List<Map<String, dynamic>>
          >(
            primaryApprovers,
            (value) =>
                pulumi.Input.encodeList<UserSetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalStageTimeOutInDays: pulumi.decodeOptionalInput(
        map['approvalStageTimeOutInDays'],
        pulumi.decodeInt,
      ),
      escalationApprovers: pulumi.decodeOptionalInput(
        map['escalationApprovers'],
        (value) => pulumi.decodeObjectList(value, UserSetResponse.fromMap),
      ),
      escalationTimeInMinutes: pulumi.decodeOptionalInput(
        map['escalationTimeInMinutes'],
        pulumi.decodeInt,
      ),
      isApproverJustificationRequired: pulumi.decodeOptionalInput(
        map['isApproverJustificationRequired'],
        pulumi.decodeBool,
      ),
      isEscalationEnabled: pulumi.decodeOptionalInput(
        map['isEscalationEnabled'],
        pulumi.decodeBool,
      ),
      primaryApprovers: pulumi.decodeOptionalInput(
        map['primaryApprovers'],
        (value) => pulumi.decodeObjectList(value, UserSetResponse.fromMap),
      ),
    );
  }
}
