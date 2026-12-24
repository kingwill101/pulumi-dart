// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a metric to optimize.
class const GoogleCloudMlV1StudyConfigMetricSpecResponse({
  /// The optimization goal of the metric.
  required final pulumi.Input<String> goal,

  /// The name of the metric.
  required final pulumi.Input<String> metric,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'goal': goal, 'metric': metric};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeInput(map['goal'], pulumi.decodeString),
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
    );
  }
}
