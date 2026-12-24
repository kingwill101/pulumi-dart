// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detail of a container execution. It contains the job names of the lifecycle of a container execution.
class const GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailContainerDetailResponse({
  /// The names of the previously failed CustomJob for the main container executions. The list includes the all attempts in chronological order.
  required final pulumi.Input<List<String>> failedMainJobs,

  /// The names of the previously failed CustomJob for the pre-caching-check container executions. This job will be available if the PipelineJob.pipeline_spec specifies the `pre_caching_check` hook in the lifecycle events. The list includes the all attempts in chronological order.
  required final pulumi.Input<List<String>> failedPreCachingCheckJobs,

  /// The name of the CustomJob for the main container execution.
  required final pulumi.Input<String> mainJob,

  /// The name of the CustomJob for the pre-caching-check container execution. This job will be available if the PipelineJob.pipeline_spec specifies the `pre_caching_check` hook in the lifecycle events.
  required final pulumi.Input<String> preCachingCheckJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedMainJobs': failedMainJobs,
      'failedPreCachingCheckJobs': failedPreCachingCheckJobs,
      'mainJob': mainJob,
      'preCachingCheckJob': preCachingCheckJob,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedMainJobs: pulumi.decodeInput(
        map['failedMainJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failedPreCachingCheckJobs: pulumi.decodeInput(
        map['failedPreCachingCheckJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mainJob: pulumi.decodeInput(map['mainJob'], pulumi.decodeString),
      preCachingCheckJob: pulumi.decodeInput(
        map['preCachingCheckJob'],
        pulumi.decodeString,
      ),
    );
  }
}
