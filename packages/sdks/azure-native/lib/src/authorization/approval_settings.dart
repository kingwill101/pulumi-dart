// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'approval_stage.dart';

/// The approval settings.
class const ApprovalSettings({
  /// The type of rule
  final pulumi.Input<dynamic>? approvalMode,

  /// The approval stages of the request.
  final pulumi.Input<List<ApprovalStage>?>? approvalStages,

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
            List<ApprovalStage>,
            List<Map<String, dynamic>>
          >(
            approvalStages,
            (value) =>
                pulumi.Input.encodeList<ApprovalStage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        (value) => value,
      ),
      approvalStages: pulumi.decodeOptionalInput(
        map['approvalStages'],
        (value) => pulumi.decodeObjectList(value, ApprovalStage.fromMap),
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
