// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a metric in the destination AMW account.
class const MetricResponse({
  /// The name of the metric.
  required final pulumi.Input<String> metricName,

  /// The namespace of the metric.
  required final pulumi.Input<String> metricNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'metricNamespace': metricNamespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
