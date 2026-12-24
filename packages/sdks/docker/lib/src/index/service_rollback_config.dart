// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceRollbackConfig({
  /// Delay between task rollbacks (ns|us|ms|s|m|h). Defaults to `0s`.
  final pulumi.Input<String?>? delay,

  /// Action on rollback failure: pause | continue. Defaults to `pause`.
  final pulumi.Input<String?>? failureAction,

  /// Failure rate to tolerate during a rollback. Defaults to `0.0`.
  final pulumi.Input<String?>? maxFailureRatio,

  /// Duration after each task rollback to monitor for failure (ns|us|ms|s|m|h). Defaults to `5s`.
  final pulumi.Input<String?>? monitor,

  /// Rollback order: either 'stop-first' or 'start-first'. Defaults to `stop-first`.
  final pulumi.Input<String?>? order,

  /// Maximum number of tasks to be rollbacked in one iteration. Defaults to `1`
  final pulumi.Input<int?>? parallelism,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delay': ?delay,
      'failureAction': ?failureAction,
      'maxFailureRatio': ?maxFailureRatio,
      'monitor': ?monitor,
      'order': ?order,
      'parallelism': ?parallelism,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delay: pulumi.decodeOptionalInput(map['delay'], pulumi.decodeString),
      failureAction: pulumi.decodeOptionalInput(
        map['failureAction'],
        pulumi.decodeString,
      ),
      maxFailureRatio: pulumi.decodeOptionalInput(
        map['maxFailureRatio'],
        pulumi.decodeString,
      ),
      monitor: pulumi.decodeOptionalInput(map['monitor'], pulumi.decodeString),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
    );
  }
}
