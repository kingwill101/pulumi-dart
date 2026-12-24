// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compound_assessment_details_response.dart';
import 'target_assessment_arm_ids_response.dart';

/// Properties of a compound assessment.
class const CompoundAssessmentPropertiesResponse({
  /// Details of the compound assessment.
  required final pulumi.Input<CompoundAssessmentDetailsResponse> details,

  /// Fallback machine assessment ARM ID.
  final pulumi.Input<String?>? fallbackMachineAssessmentArmId,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// ARM IDs of the target assessments.
  required final pulumi.Input<TargetAssessmentArmIdsResponse>
  targetAssessmentArmIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details':
          pulumi.Input.mapInputValue<
            CompoundAssessmentDetailsResponse,
            Map<String, dynamic>
          >(details, (value) => value.toMap()),
      'fallbackMachineAssessmentArmId': ?fallbackMachineAssessmentArmId,
      'provisioningState': provisioningState,
      'targetAssessmentArmIds':
          pulumi.Input.mapInputValue<
            TargetAssessmentArmIdsResponse,
            Map<String, dynamic>
          >(targetAssessmentArmIds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeObjectInput(
        map['details'],
        CompoundAssessmentDetailsResponse.fromMap,
      ),
      fallbackMachineAssessmentArmId: pulumi.decodeOptionalInput(
        map['fallbackMachineAssessmentArmId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      targetAssessmentArmIds: pulumi.decodeObjectInput(
        map['targetAssessmentArmIds'],
        TargetAssessmentArmIdsResponse.fromMap,
      ),
    );
  }
}
