// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_approval_settings_approval_stage_alternative_approver.dart';
import 'access_package_assignment_policy_approval_settings_approval_stage_primary_approver.dart';

class const AccessPackageAssignmentPolicyApprovalSettingsApprovalStage({
  /// If no action taken, forward to alternate approvers?
  final pulumi.Input<bool?>? alternativeApprovalEnabled,

  /// If escalation is enabled and the primary approvers do not respond before the escalation time, the escalationApprovers are the users who will be asked to approve requests. This can be a collection of singleUser, groupMembers, requestorManager, internalSponsors and externalSponsors. When creating or updating a policy, if there are no escalation approvers, or escalation approvers are not required for the stage, the value of this property should be an empty collection
  final pulumi.Input<
    List<
      AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover
    >?
  >?
  alternativeApprovers,

  /// Decision must be made in how many days? If a request is not approved within this time period after it is made, it will be automatically rejected
  required final pulumi.Input<int> approvalTimeoutInDays,

  /// Whether an approver must provide a justification for their decision. Justification is visible to other approvers and the requestor
  final pulumi.Input<bool?>? approverJustificationRequired,

  /// Forward to alternate approver(s) after how many days?
  final pulumi.Input<int?>? enableAlternativeApprovalInDays,

  /// The users who will be asked to approve requests. A collection of singleUser, groupMembers, requestorManager, internalSponsors and externalSponsors. When creating or updating a policy, include at least one userSet in this collection
  final pulumi.Input<
    List<
      AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover
    >?
  >?
  primaryApprovers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeApprovalEnabled': ?alternativeApprovalEnabled,
      'alternativeApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover
            >,
            List<Map<String, dynamic>>
          >(
            alternativeApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'approvalTimeoutInDays': approvalTimeoutInDays,
      'approverJustificationRequired': ?approverJustificationRequired,
      'enableAlternativeApprovalInDays': ?enableAlternativeApprovalInDays,
      'primaryApprovers':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover
            >,
            List<Map<String, dynamic>>
          >(
            primaryApprovers,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeApprovalEnabled: pulumi.decodeOptionalInput(
        map['alternativeApprovalEnabled'],
        pulumi.decodeBool,
      ),
      alternativeApprovers: pulumi.decodeOptionalInput(
        map['alternativeApprovers'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyApprovalSettingsApprovalStageAlternativeApprover
              .fromMap,
        ),
      ),
      approvalTimeoutInDays: pulumi.decodeInput(
        map['approvalTimeoutInDays'],
        pulumi.decodeInt,
      ),
      approverJustificationRequired: pulumi.decodeOptionalInput(
        map['approverJustificationRequired'],
        pulumi.decodeBool,
      ),
      enableAlternativeApprovalInDays: pulumi.decodeOptionalInput(
        map['enableAlternativeApprovalInDays'],
        pulumi.decodeInt,
      ),
      primaryApprovers: pulumi.decodeOptionalInput(
        map['primaryApprovers'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyApprovalSettingsApprovalStagePrimaryApprover
              .fromMap,
        ),
      ),
    );
  }
}
