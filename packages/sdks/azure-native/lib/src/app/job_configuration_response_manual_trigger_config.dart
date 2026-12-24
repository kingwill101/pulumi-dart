// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Manual trigger configuration for a single execution job. Properties replicaCompletionCount and parallelism would be set to 1 by default
class const JobConfigurationResponseManualTriggerConfig({
  /// Number of parallel replicas of a job that can run at a given time.
  final pulumi.Input<int?>? parallelism,

  /// Minimum number of successful replica completions before overall job completion.
  final pulumi.Input<int?>? replicaCompletionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': ?parallelism,
      'replicaCompletionCount': ?replicaCompletionCount,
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
    );
  }
}
