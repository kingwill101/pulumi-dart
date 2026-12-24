// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a metric to optimize.
class const GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecResponse({
  /// The optimization goal of the metric.
  required final pulumi.Input<String> goal,

  /// The ID of the metric. Must not contain whitespaces.
  required final pulumi.Input<String> metricId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'goal': goal, 'metricId': metricId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      goal: pulumi.decodeInput(map['goal'], pulumi.decodeString),
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
    );
  }
}
