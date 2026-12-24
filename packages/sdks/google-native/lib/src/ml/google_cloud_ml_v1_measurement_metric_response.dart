// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message representing a metric in the measurement.
class const GoogleCloudMlV1MeasurementMetricResponse({
  /// Metric name.
  required final pulumi.Input<String> metric,

  /// The value for this metric.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metric': metric, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metric: pulumi.decodeInput(map['metric'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
