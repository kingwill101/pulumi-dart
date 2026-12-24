// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperParameterTuningJobTrainingJobDefinitionTuningObjective({
  /// Metric name for objective.
  required final pulumi.Input<String> metricName,

  /// Optimization direction. Valid values include `Minimize` and `Maximize`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metricName': metricName, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
