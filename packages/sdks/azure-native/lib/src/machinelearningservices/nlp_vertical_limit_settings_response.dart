// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Job execution constraints.
class NlpVerticalLimitSettingsResponse {
  /// Maximum Concurrent AutoML iterations.
  final pulumi.Input<int?>? maxConcurrentTrials;

  /// Number of AutoML iterations.
  final pulumi.Input<int?>? maxTrials;

  /// AutoML job timeout.
  final pulumi.Input<String?>? timeout;

  /// Creates a new [NlpVerticalLimitSettingsResponse].
  /// [maxConcurrentTrials] Maximum Concurrent AutoML iterations.
  /// [maxTrials] Number of AutoML iterations.
  /// [timeout] AutoML job timeout.
  new({
    pulumi.Input<int?>? maxConcurrentTrials,
    pulumi.Input<int?>? maxTrials,
    pulumi.Input<String?>? timeout,
  }) : maxConcurrentTrials = maxConcurrentTrials ?? pulumi.Input.fromValue(1),
       maxTrials = maxTrials ?? pulumi.Input.fromValue(1),
       timeout = timeout ?? pulumi.Input.fromValue('P7D');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxConcurrentTrials': ?maxConcurrentTrials,
      'maxTrials': ?maxTrials,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxConcurrentTrials: pulumi.decodeOptionalInput(
        map['maxConcurrentTrials'],
        pulumi.decodeInt,
      ),
      maxTrials: pulumi.decodeOptionalInput(map['maxTrials'], pulumi.decodeInt),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
