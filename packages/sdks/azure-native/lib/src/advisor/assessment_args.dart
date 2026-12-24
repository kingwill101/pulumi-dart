// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_advisor_assessment_args_doc}
/// The set of arguments for Assessment.
/// {@endtemplate}
/// {@macro pulumi_advisor_assessment_args_doc}
class const AssessmentArgs({
  /// Advisor assessment name.
  final pulumi.Input<String?>? assessmentName,

  /// Assessment Type Locale.
  final pulumi.Input<String?>? locale,

  /// Assessment Type Id.
  final pulumi.Input<String?>? typeId,

  /// Workload Id.
  final pulumi.Input<String?>? workloadId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentName': ?assessmentName,
      'locale': ?locale,
      'typeId': ?typeId,
      'workloadId': ?workloadId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      typeId: pulumi.decodeOptionalInput(map['typeId'], pulumi.decodeString),
      workloadId: pulumi.decodeOptionalInput(
        map['workloadId'],
        pulumi.decodeString,
      ),
    );
  }
}
