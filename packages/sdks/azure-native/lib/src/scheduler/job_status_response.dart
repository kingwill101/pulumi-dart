// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const JobStatusResponse({
  /// Gets the number of times this job has executed.
  required final pulumi.Input<int> executionCount,

  /// Gets the number of times this job has failed.
  required final pulumi.Input<int> failureCount,

  /// Gets the number of faulted occurrences (occurrences that were retried and failed as many times as the retry policy states).
  required final pulumi.Input<int> faultedCount,

  /// Gets the time the last occurrence executed in ISO-8601 format.  Could be empty if job has not run yet.
  required final pulumi.Input<String> lastExecutionTime,

  /// Gets the time of the next occurrence in ISO-8601 format. Could be empty if the job is completed.
  required final pulumi.Input<String> nextExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionCount': executionCount,
      'failureCount': failureCount,
      'faultedCount': faultedCount,
      'lastExecutionTime': lastExecutionTime,
      'nextExecutionTime': nextExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionCount: pulumi.decodeInput(
        map['executionCount'],
        pulumi.decodeInt,
      ),
      failureCount: pulumi.decodeInput(map['failureCount'], pulumi.decodeInt),
      faultedCount: pulumi.decodeInput(map['faultedCount'], pulumi.decodeInt),
      lastExecutionTime: pulumi.decodeInput(
        map['lastExecutionTime'],
        pulumi.decodeString,
      ),
      nextExecutionTime: pulumi.decodeInput(
        map['nextExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
