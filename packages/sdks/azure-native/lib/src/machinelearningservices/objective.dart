// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Optimization objective.
class const Objective({
  /// [Required] Defines supported metric goals for hyperparameter tuning
  required final pulumi.Input<dynamic> goal,

  /// [Required] Name of the metric to optimize.
  required final pulumi.Input<String> primaryMetric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'goal': goal, 'primaryMetric': primaryMetric};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeInput(map['goal'], (value) => value),
      primaryMetric: pulumi.decodeInput(
        map['primaryMetric'],
        pulumi.decodeString,
      ),
    );
  }
}
