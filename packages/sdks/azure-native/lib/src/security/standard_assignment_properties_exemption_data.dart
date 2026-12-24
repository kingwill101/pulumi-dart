// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assigned_assessment_item.dart';

/// Additional data about assignment that has Exempt effect
class const StandardAssignmentPropertiesExemptionData({
  /// Component item with key as applied to this standard assignment over the given scope
  final pulumi.Input<AssignedAssessmentItem?>? assignedAssessment,

  /// Exemption category of this assignment
  final pulumi.Input<dynamic>? exemptionCategory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedAssessment':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedAssessmentItem,
            Map<String, dynamic>
          >(assignedAssessment, (value) => value.toMap()),
      'exemptionCategory': ?exemptionCategory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedAssessment: pulumi.decodeOptionalObjectInput(
        map['assignedAssessment'],
        AssignedAssessmentItem.fromMap,
      ),
      exemptionCategory: pulumi.decodeOptionalInput(
        map['exemptionCategory'],
        (value) => value,
      ),
    );
  }
}
