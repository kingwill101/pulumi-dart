// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'target_assessment_arm_ids.dart';

/// Properties of a compound assessment.
class const CompoundAssessmentProperties({
  /// Fallback machine assessment ARM ID.
  final pulumi.Input<String?>? fallbackMachineAssessmentArmId,

  /// ARM IDs of the target assessments.
  required final pulumi.Input<TargetAssessmentArmIds> targetAssessmentArmIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fallbackMachineAssessmentArmId': ?fallbackMachineAssessmentArmId,
      'targetAssessmentArmIds':
          pulumi.Input.mapInputValue<
            TargetAssessmentArmIds,
            Map<String, dynamic>
          >(targetAssessmentArmIds, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackMachineAssessmentArmId: pulumi.decodeOptionalInput(
        map['fallbackMachineAssessmentArmId'],
        pulumi.decodeString,
      ),
      targetAssessmentArmIds: pulumi.decodeObjectInput(
        map['targetAssessmentArmIds'],
        TargetAssessmentArmIds.fromMap,
      ),
    );
  }
}
