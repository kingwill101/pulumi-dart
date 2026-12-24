// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detailed info for a custom job executor.
class const GoogleCloudAiplatformV1beta1PipelineTaskExecutorDetailCustomJobDetailResponse({
  /// The names of the previously failed CustomJob. The list includes the all attempts in chronological order.
  required final pulumi.Input<List<String>> failedJobs,

  /// The name of the CustomJob.
  required final pulumi.Input<String> job,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'failedJobs': failedJobs, 'job': job};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedJobs: pulumi.decodeInput(
        map['failedJobs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      job: pulumi.decodeInput(map['job'], pulumi.decodeString),
    );
  }
}
