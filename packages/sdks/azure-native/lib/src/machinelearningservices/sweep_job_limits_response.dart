// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sweep Job limit class.
class const SweepJobLimitsResponse({
  /// Expected value is 'Sweep'.
  required final pulumi.Input<String> jobLimitsType,

  /// Sweep Job max concurrent trials.
  final pulumi.Input<int?>? maxConcurrentTrials,

  /// Sweep Job max total trials.
  final pulumi.Input<int?>? maxTotalTrials,

  /// The max run duration in ISO 8601 format, after which the job will be cancelled. Only supports duration with precision as low as Seconds.
  final pulumi.Input<String?>? timeout,

  /// Sweep Job Trial timeout value.
  final pulumi.Input<String?>? trialTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobLimitsType': jobLimitsType,
      'maxConcurrentTrials': ?maxConcurrentTrials,
      'maxTotalTrials': ?maxTotalTrials,
      'timeout': ?timeout,
      'trialTimeout': ?trialTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobLimitsType: pulumi.decodeInput(
        map['jobLimitsType'],
        pulumi.decodeString,
      ),
      maxConcurrentTrials: pulumi.decodeOptionalInput(
        map['maxConcurrentTrials'],
        pulumi.decodeInt,
      ),
      maxTotalTrials: pulumi.decodeOptionalInput(
        map['maxTotalTrials'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      trialTimeout: pulumi.decodeOptionalInput(
        map['trialTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
