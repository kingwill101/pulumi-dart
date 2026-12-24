// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows autoscaling based on Stackdriver metrics.
class const CustomMetricResponse({
  /// Allows filtering on the metric's fields.
  required final pulumi.Input<String> filter,

  /// The name of the metric.
  required final pulumi.Input<String> metricName,

  /// May be used instead of target_utilization when an instance can handle a specific amount of work/resources and the metric value is equal to the current amount of work remaining. The autoscaler will try to keep the number of instances equal to the metric value divided by single_instance_assignment.
  required final pulumi.Input<double> singleInstanceAssignment,

  /// The type of the metric. Must be a string representing a Stackdriver metric type e.g. GAGUE, DELTA_PER_SECOND, etc.
  required final pulumi.Input<String> targetType,

  /// The target value for the metric.
  required final pulumi.Input<double> targetUtilization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': filter,
      'metricName': metricName,
      'singleInstanceAssignment': singleInstanceAssignment,
      'targetType': targetType,
      'targetUtilization': targetUtilization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      singleInstanceAssignment: pulumi.decodeInput(
        map['singleInstanceAssignment'],
        pulumi.decodeNumber,
      ),
      targetType: pulumi.decodeInput(map['targetType'], pulumi.decodeString),
      targetUtilization: pulumi.decodeInput(
        map['targetUtilization'],
        pulumi.decodeNumber,
      ),
    );
  }
}
