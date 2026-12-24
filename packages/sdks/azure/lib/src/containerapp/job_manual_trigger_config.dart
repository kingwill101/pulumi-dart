// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobManualTriggerConfig({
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
