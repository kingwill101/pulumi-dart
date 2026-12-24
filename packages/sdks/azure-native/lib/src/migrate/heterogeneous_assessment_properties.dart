// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of an assessment.
class const HeterogeneousAssessmentProperties({
  /// Arm id of partner assessments.
  final pulumi.Input<List<String>?>? assessmentArmIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessmentArmIds': ?assessmentArmIds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentArmIds: pulumi.decodeOptionalInput(
        map['assessmentArmIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
