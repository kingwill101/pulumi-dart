// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_pipeline_job_aiplatform_v1beta1_args_doc}
/// Arguments for getPipelineJob.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_pipeline_job_aiplatform_v1beta1_args_doc}
class const GetPipelineJobAiplatformV1beta1Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> pipelineJobId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'pipelineJobId': pipelineJobId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      pipelineJobId: pulumi.decodeInput(
        map['pipelineJobId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
