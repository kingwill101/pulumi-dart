// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an early termination policy based on slack criteria, and a frequency and delay interval for evaluation
class BanditPolicyResponse {
  /// Number of intervals by which to delay the first evaluation.
  final pulumi.Input<int?>? delayEvaluation;

  /// Interval (number of runs) between policy evaluations.
  final pulumi.Input<int?>? evaluationInterval;

  /// Expected value is 'Bandit'.
  final pulumi.Input<String> policyType;

  /// Absolute distance allowed from the best performing run.
  final pulumi.Input<double?>? slackAmount;

  /// Ratio of the allowed distance from the best performing run.
  final pulumi.Input<double?>? slackFactor;

  /// Creates a new [BanditPolicyResponse].
  /// [delayEvaluation] Number of intervals by which to delay the first evaluation.
  /// [evaluationInterval] Interval (number of runs) between policy evaluations.
  /// [policyType] Expected value is 'Bandit'.
  /// [slackAmount] Absolute distance allowed from the best performing run.
  /// [slackFactor] Ratio of the allowed distance from the best performing run.
  new({
    pulumi.Input<int?>? delayEvaluation,
    pulumi.Input<int?>? evaluationInterval,
    required this.policyType,
    pulumi.Input<double?>? slackAmount,
    pulumi.Input<double?>? slackFactor,
  }) : delayEvaluation = delayEvaluation ?? pulumi.Input.fromValue(0),
       evaluationInterval = evaluationInterval ?? pulumi.Input.fromValue(0),
       slackAmount = slackAmount ?? pulumi.Input.fromValue(0),
       slackFactor = slackFactor ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delayEvaluation': ?delayEvaluation,
      'evaluationInterval': ?evaluationInterval,
      'policyType': policyType,
      'slackAmount': ?slackAmount,
      'slackFactor': ?slackFactor,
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
      slackAmount: pulumi.decodeOptionalInput(
        map['slackAmount'],
        pulumi.decodeNumber,
      ),
      slackFactor: pulumi.decodeOptionalInput(
        map['slackFactor'],
        pulumi.decodeNumber,
      ),
    );
  }
}
