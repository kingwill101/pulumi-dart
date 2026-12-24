// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_scale_response.dart';

/// Trigger configuration of an event driven job.
class const JobConfigurationResponseEventTriggerConfig({
  /// Number of parallel replicas of a job that can run at a given time.
  final pulumi.Input<int?>? parallelism,

  /// Minimum number of successful replica completions before overall job completion.
  final pulumi.Input<int?>? replicaCompletionCount,

  /// Scaling configurations for event driven jobs.
  final pulumi.Input<JobScaleResponse?>? scale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': ?parallelism,
      'replicaCompletionCount': ?replicaCompletionCount,
      'scale':
          ?pulumi.Input.mapOptionalInputValue<
            JobScaleResponse,
            Map<String, dynamic>
          >(scale, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
      replicaCompletionCount: pulumi.decodeOptionalInput(
        map['replicaCompletionCount'],
        pulumi.decodeInt,
      ),
      scale: pulumi.decodeOptionalObjectInput(
        map['scale'],
        JobScaleResponse.fromMap,
      ),
    );
  }
}
