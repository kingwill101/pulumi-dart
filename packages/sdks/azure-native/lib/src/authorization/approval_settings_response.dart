// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_stage_response.dart';

/// The approval settings.
class const ApprovalSettingsResponse({
  /// The type of rule
  final pulumi.Input<String?>? approvalMode,

  /// The approval stages of the request.
  final pulumi.Input<List<ApprovalStageResponse>?>? approvalStages,

  /// Determines whether approval is required or not.
  final pulumi.Input<bool?>? isApprovalRequired,

  /// Determines whether approval is required for assignment extension.
  final pulumi.Input<bool?>? isApprovalRequiredForExtension,

  /// Determine whether requestor justification is required.
  final pulumi.Input<bool?>? isRequestorJustificationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalMode': ?approvalMode,
      'approvalStages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApprovalStageResponse>,
            List<Map<String, dynamic>>
          >(
            approvalStages,
            (value) =>
                pulumi.Input.encodeList<
                  ApprovalStageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isApprovalRequired': ?isApprovalRequired,
      'isApprovalRequiredForExtension': ?isApprovalRequiredForExtension,
      'isRequestorJustificationRequired': ?isRequestorJustificationRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalMode: pulumi.decodeOptionalInput(
        map['approvalMode'],
        pulumi.decodeString,
      ),
      approvalStages: pulumi.decodeOptionalInput(
        map['approvalStages'],
        (value) =>
            pulumi.decodeObjectList(value, ApprovalStageResponse.fromMap),
      ),
      isApprovalRequired: pulumi.decodeOptionalInput(
        map['isApprovalRequired'],
        pulumi.decodeBool,
      ),
      isApprovalRequiredForExtension: pulumi.decodeOptionalInput(
        map['isApprovalRequiredForExtension'],
        pulumi.decodeBool,
      ),
      isRequestorJustificationRequired: pulumi.decodeOptionalInput(
        map['isRequestorJustificationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
