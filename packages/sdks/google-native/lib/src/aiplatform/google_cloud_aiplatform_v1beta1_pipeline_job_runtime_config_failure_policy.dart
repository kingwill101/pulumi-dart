import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the failure policy of a pipeline. Currently, the default of a pipeline is that the pipeline will continue to run until no more tasks can be executed, also known as PIPELINE_FAILURE_POLICY_FAIL_SLOW. However, if a pipeline is set to PIPELINE_FAILURE_POLICY_FAIL_FAST, it will stop scheduling any new tasks when a task has failed. Any scheduled tasks will continue to completion.
enum GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigFailurePolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  pipelineFailurePolicyUnspecified("PIPELINE_FAILURE_POLICY_UNSPECIFIED"),
  pipelineFailurePolicyFailSlow("PIPELINE_FAILURE_POLICY_FAIL_SLOW"),
  pipelineFailurePolicyFailFast("PIPELINE_FAILURE_POLICY_FAIL_FAST");

  static GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigFailurePolicy
  fromValue(String value) => switch (value) {
    "PIPELINE_FAILURE_POLICY_UNSPECIFIED" => .pipelineFailurePolicyUnspecified,
    "PIPELINE_FAILURE_POLICY_FAIL_SLOW" => .pipelineFailurePolicyFailSlow,
    "PIPELINE_FAILURE_POLICY_FAIL_FAST" => .pipelineFailurePolicyFailFast,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1PipelineJobRuntimeConfigFailurePolicy value: $value',
    ),
  };
}
