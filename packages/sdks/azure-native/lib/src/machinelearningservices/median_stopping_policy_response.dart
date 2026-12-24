// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an early termination policy based on running averages of the primary metric of all runs
class MedianStoppingPolicyResponse {
  /// Number of intervals by which to delay the first evaluation.
  final pulumi.Input<int?>? delayEvaluation;

  /// Interval (number of runs) between policy evaluations.
  final pulumi.Input<int?>? evaluationInterval;

  /// Expected value is 'MedianStopping'.
  final pulumi.Input<String> policyType;

  /// Creates a new [MedianStoppingPolicyResponse].
  /// [delayEvaluation] Number of intervals by which to delay the first evaluation.
  /// [evaluationInterval] Interval (number of runs) between policy evaluations.
  /// [policyType] Expected value is 'MedianStopping'.
  new({
    pulumi.Input<int?>? delayEvaluation,
    pulumi.Input<int?>? evaluationInterval,
    required this.policyType,
  }) : delayEvaluation = delayEvaluation ?? pulumi.Input.fromValue(0),
       evaluationInterval = evaluationInterval ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delayEvaluation': ?delayEvaluation,
      'evaluationInterval': ?evaluationInterval,
      'policyType': policyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delayEvaluation: pulumi.decodeOptionalInput(
        map['delayEvaluation'],
        pulumi.decodeInt,
      ),
      evaluationInterval: pulumi.decodeOptionalInput(
        map['evaluationInterval'],
        pulumi.decodeInt,
      ),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
    );
  }
}
