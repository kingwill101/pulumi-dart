// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_package_assignment_policy_approval_settings_approval_stage.dart';

class const AccessPackageAssignmentPolicyApprovalSettings({
  /// Whether an approval is required.
  final pulumi.Input<bool?>? approvalRequired,

  /// Whether an approval is required to grant extension. Same approval settings used to approve initial access will apply.
  final pulumi.Input<bool?>? approvalRequiredForExtension,

  /// An `approvalStage` block specifying the process to obtain an approval, as documented below.
  final pulumi.Input<
    List<AccessPackageAssignmentPolicyApprovalSettingsApprovalStage>?
  >?
  approvalStages,

  /// Whether a requestor is required to provide a justification to request an access package. Justification is visible to approvers and the requestor.
  final pulumi.Input<bool?>? requestorJustificationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRequired': ?approvalRequired,
      'approvalRequiredForExtension': ?approvalRequiredForExtension,
      'approvalStages':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessPackageAssignmentPolicyApprovalSettingsApprovalStage>,
            List<Map<String, dynamic>>
          >(
            approvalStages,
            (value) =>
                pulumi.Input.encodeList<
                  AccessPackageAssignmentPolicyApprovalSettingsApprovalStage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestorJustificationRequired': ?requestorJustificationRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      approvalRequiredForExtension: pulumi.decodeOptionalInput(
        map['approvalRequiredForExtension'],
        pulumi.decodeBool,
      ),
      approvalStages: pulumi.decodeOptionalInput(
        map['approvalStages'],
        (value) => pulumi.decodeObjectList(
          value,
          AccessPackageAssignmentPolicyApprovalSettingsApprovalStage.fromMap,
        ),
      ),
      requestorJustificationRequired: pulumi.decodeOptionalInput(
        map['requestorJustificationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
