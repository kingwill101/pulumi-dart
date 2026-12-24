// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_auditmanager_assessment_report_assessment_report_args_doc}
/// The set of arguments for AssessmentReport.
/// {@endtemplate}
/// {@macro pulumi_auditmanager_assessment_report_assessment_report_args_doc}
class const AssessmentReportArgs({
  /// Unique identifier of the assessment to create the report from.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> assessmentId,

  /// Description of the assessment report.
  final pulumi.Input<String?>? description,

  /// Name of the assessment report.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentId': assessmentId,
      'description': ?description,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentId: pulumi.decodeInput(
        map['assessmentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
