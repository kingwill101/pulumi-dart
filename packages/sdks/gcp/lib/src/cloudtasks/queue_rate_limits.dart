// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueRateLimits({
  /// (Output)
  /// The max burst size.
  /// Max burst size limits how fast tasks in queue are processed when many tasks are
  /// in the queue and the rate is high. This field allows the queue to have a high
  /// rate so processing starts shortly after a task is enqueued, but still limits
  /// resource usage when many tasks are enqueued in a short period of time.
  final pulumi.Input<int?>? maxBurstSize,

  /// The maximum number of concurrent tasks that Cloud Tasks allows to
  /// be dispatched for this queue. After this threshold has been
  /// reached, Cloud Tasks stops dispatching tasks until the number of
  /// concurrent requests decreases.
  final pulumi.Input<int?>? maxConcurrentDispatches,

  /// The maximum rate at which tasks are dispatched from this queue.
  /// If unspecified when the queue is created, Cloud Tasks will pick the default.
  final pulumi.Input<double?>? maxDispatchesPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxBurstSize': ?maxBurstSize,
      'maxConcurrentDispatches': ?maxConcurrentDispatches,
      'maxDispatchesPerSecond': ?maxDispatchesPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxBurstSize: pulumi.decodeOptionalInput(
        map['maxBurstSize'],
        pulumi.decodeInt,
      ),
      maxConcurrentDispatches: pulumi.decodeOptionalInput(
        map['maxConcurrentDispatches'],
        pulumi.decodeInt,
      ),
      maxDispatchesPerSecond: pulumi.decodeOptionalInput(
        map['maxDispatchesPerSecond'],
        pulumi.decodeNumber,
      ),
    );
  }
}
