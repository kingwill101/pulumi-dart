// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cron formatted repeating trigger schedule ("* * * * *") for cronjobs. Properties completions and parallelism would be set to 1 by default
class const JobConfigurationResponseScheduleTriggerConfig({
  /// Cron formatted repeating schedule ("* * * * *") of a Cron Job.
  required final pulumi.Input<String> cronExpression,

  /// Number of parallel replicas of a job that can run at a given time.
  final pulumi.Input<int?>? parallelism,

  /// Minimum number of successful replica completions before overall job completion.
  final pulumi.Input<int?>? replicaCompletionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronExpression': cronExpression,
      'parallelism': ?parallelism,
      'replicaCompletionCount': ?replicaCompletionCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronExpression: pulumi.decodeInput(
        map['cronExpression'],
        pulumi.decodeString,
      ),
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
