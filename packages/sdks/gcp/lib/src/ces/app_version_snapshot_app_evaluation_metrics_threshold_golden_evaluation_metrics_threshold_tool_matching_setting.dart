// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppVersionSnapshotAppEvaluationMetricsThresholdGoldenEvaluationMetricsThresholdToolMatchingSetting({
  /// (Output)
  /// Defines the behavior when an extra tool call is encountered. An extra
  /// tool call is a tool call that is present in the execution but does
  /// not match any tool call in the golden expectation.
  /// Possible values:
  /// FAIL
  /// ALLOW
  final pulumi.Input<String?>? extraToolCallBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'extraToolCallBehavior': ?extraToolCallBehavior};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extraToolCallBehavior: pulumi.decodeOptionalInput(
        map['extraToolCallBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
