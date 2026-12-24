// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleCreatePipelineJobRequestPipelineJobRuntimeConfig({
  /// Possible values: PIPELINE_FAILURE_POLICY_FAIL_SLOW PIPELINE_FAILURE_POLICY_FAIL_FAST
  final pulumi.Input<String?>? failurePolicy,

  /// A path in a Cloud Storage bucket, which will be treated as the root output directory of the pipeline. It is used by the system to generate the paths of output artifacts. The artifact paths are generated with a sub-path pattern `{job_id}/{task_id}/{output_key}` under the specified output directory. The service account specified in this pipeline must have the `storage.objects.get` and `storage.objects.create` permissions for this bucket.
  required final pulumi.Input<String> gcsOutputDirectory,

  /// The runtime parameters of the PipelineJob. The parameters will be passed into PipelineJob.pipeline_spec to replace the placeholders at runtime. This field is used by pipelines built using `PipelineJob.pipeline_spec.schema_version` 2.1.0, such as pipelines built using Kubeflow Pipelines SDK 1.9 or higher and the v2 DSL.
  ///
  /// &lt;a name="nestedCreatePipelineJobRequestPipelineJobTemplateMetadata"&gt;&lt;/a&gt;The `templateMetadata` block contains:
  final pulumi.Input<Map<String, String>?>? parameterValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failurePolicy': ?failurePolicy,
      'gcsOutputDirectory': gcsOutputDirectory,
      'parameterValues': ?parameterValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failurePolicy: pulumi.decodeOptionalInput(
        map['failurePolicy'],
        pulumi.decodeString,
      ),
      gcsOutputDirectory: pulumi.decodeInput(
        map['gcsOutputDirectory'],
        pulumi.decodeString,
      ),
      parameterValues: pulumi.decodeOptionalInput(
        map['parameterValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
