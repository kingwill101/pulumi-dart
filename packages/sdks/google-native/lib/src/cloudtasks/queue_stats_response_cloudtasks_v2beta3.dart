// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Statistics for a queue.
class const QueueStatsResponseCloudtasksV2beta3({
  /// The number of requests that the queue has dispatched but has not received a reply for yet.
  required final pulumi.Input<String> concurrentDispatchesCount,

  /// The current maximum number of tasks per second executed by the queue. The maximum value of this variable is controlled by the RateLimits of the Queue. However, this value could be less to avoid overloading the endpoints tasks in the queue are targeting.
  required final pulumi.Input<double> effectiveExecutionRate,

  /// The number of tasks that the queue has dispatched and received a reply for during the last minute. This variable counts both successful and non-successful executions.
  required final pulumi.Input<String> executedLastMinuteCount,

  /// An estimation of the nearest time in the future where a task in the queue is scheduled to be executed.
  required final pulumi.Input<String> oldestEstimatedArrivalTime,

  /// An estimation of the number of tasks in the queue, that is, the tasks in the queue that haven't been executed, the tasks in the queue which the queue has dispatched but has not yet received a reply for, and the failed tasks that the queue is retrying.
  required final pulumi.Input<String> tasksCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrentDispatchesCount': concurrentDispatchesCount,
      'effectiveExecutionRate': effectiveExecutionRate,
      'executedLastMinuteCount': executedLastMinuteCount,
      'oldestEstimatedArrivalTime': oldestEstimatedArrivalTime,
      'tasksCount': tasksCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrentDispatchesCount: pulumi.decodeInput(
        map['concurrentDispatchesCount'],
        pulumi.decodeString,
      ),
      effectiveExecutionRate: pulumi.decodeInput(
        map['effectiveExecutionRate'],
        pulumi.decodeNumber,
      ),
      executedLastMinuteCount: pulumi.decodeInput(
        map['executedLastMinuteCount'],
        pulumi.decodeString,
      ),
      oldestEstimatedArrivalTime: pulumi.decodeInput(
        map['oldestEstimatedArrivalTime'],
        pulumi.decodeString,
      ),
      tasksCount: pulumi.decodeInput(map['tasksCount'], pulumi.decodeString),
    );
  }
}
