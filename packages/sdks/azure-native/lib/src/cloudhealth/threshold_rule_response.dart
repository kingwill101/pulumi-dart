// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Threshold-based evaluation rule for a signal definition
class const ThresholdRuleResponse({
  /// Operator how to compare the signal value with the threshold
  required final pulumi.Input<String> operator,

  /// Threshold value
  required final pulumi.Input<String> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'operator': operator, 'threshold': threshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeString),
    );
  }
}
