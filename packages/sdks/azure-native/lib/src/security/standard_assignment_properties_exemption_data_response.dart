// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_assessment_item_response.dart';

/// Additional data about assignment that has Exempt effect
class const StandardAssignmentPropertiesExemptionDataResponse({
  /// Component item with key as applied to this standard assignment over the given scope
  final pulumi.Input<AssignedAssessmentItemResponse?>? assignedAssessment,

  /// Exemption category of this assignment
  final pulumi.Input<String?>? exemptionCategory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedAssessmentItemResponse,
            Map<String, dynamic>
          >(assignedAssessment, (value) => value.toMap()),
      'exemptionCategory': ?exemptionCategory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedAssessment: pulumi.decodeOptionalObjectInput(
        map['assignedAssessment'],
        AssignedAssessmentItemResponse.fromMap,
      ),
      exemptionCategory: pulumi.decodeOptionalInput(
        map['exemptionCategory'],
        pulumi.decodeString,
      ),
    );
  }
}
