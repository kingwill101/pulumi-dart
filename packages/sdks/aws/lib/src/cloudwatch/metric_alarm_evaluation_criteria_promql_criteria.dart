// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetricAlarmEvaluationCriteriaPromqlCriteria({
  /// The duration, in seconds, that a contributor must be continuously breaching before it transitions to the ALARM state. Valid range: 0-86400.
  final pulumi.Input<int?>? pendingPeriod,

  /// The PromQL query that the alarm evaluates. The query must return a result of vector type. Each entry in the vector result represents an alarm contributor.
  required final pulumi.Input<String> query,

  /// The duration, in seconds, that a contributor must continuously not be breaching before it transitions back to the OK state. Valid range: 0-86400.
  final pulumi.Input<int?>? recoveryPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pendingPeriod': ?pendingPeriod,
      'query': query,
      'recoveryPeriod': ?recoveryPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pendingPeriod: pulumi.decodeOptionalInput(
        map['pendingPeriod'],
        pulumi.decodeInt,
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      recoveryPeriod: pulumi.decodeOptionalInput(
        map['recoveryPeriod'],
        pulumi.decodeInt,
      ),
    );
  }
}
