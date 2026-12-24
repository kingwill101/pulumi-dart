// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalabeling_v1beta1_get_evaluation_job_args_doc}
/// Arguments for getEvaluationJob.
/// {@endtemplate}
/// {@macro pulumi_datalabeling_v1beta1_get_evaluation_job_args_doc}
class const GetEvaluationJobArgs({
  required final pulumi.Input<String> evaluationJobId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationJobId': evaluationJobId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationJobId: pulumi.decodeInput(
        map['evaluationJobId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
