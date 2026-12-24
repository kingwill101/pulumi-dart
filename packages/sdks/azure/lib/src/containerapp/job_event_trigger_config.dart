// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_event_trigger_config_scale.dart';

class const JobEventTriggerConfig({
  /// Number of parallel replicas of a job that can run at a given time.
  final pulumi.Input<int?>? parallelism,

  /// Minimum number of successful replica completions before overall job completion.
  final pulumi.Input<int?>? replicaCompletionCount,

  /// A `scale` block as defined below.
  final pulumi.Input<List<JobEventTriggerConfigScale>?>? scales,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': ?parallelism,
      'replicaCompletionCount': ?replicaCompletionCount,
      'scales':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobEventTriggerConfigScale>,
            List<Map<String, dynamic>>
          >(
            scales,
            (value) =>
                pulumi.Input.encodeList<
                  JobEventTriggerConfigScale,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      scales: pulumi.decodeOptionalInput(
        map['scales'],
        (value) =>
            pulumi.decodeObjectList(value, JobEventTriggerConfigScale.fromMap),
      ),
    );
  }
}
