// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_advisor_get_assessment_args_doc}
/// Arguments for getAssessment.
/// {@endtemplate}
/// {@macro pulumi_advisor_get_assessment_args_doc}
class const GetAssessmentArgs({
  /// Advisor assessment name.
  required final pulumi.Input<String> assessmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assessmentName': assessmentName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
