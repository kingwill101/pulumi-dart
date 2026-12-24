// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobConfigTuningJobCompletionCriteriaConvergenceDetected({
  /// Whether to complete tuning when convergence is detected.
  final pulumi.Input<String?>? completeOnConvergence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'completeOnConvergence': ?completeOnConvergence};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completeOnConvergence: pulumi.decodeOptionalInput(
        map['completeOnConvergence'],
        pulumi.decodeString,
      ),
    );
  }
}
