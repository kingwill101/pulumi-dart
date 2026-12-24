// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message representing a metric in the measurement.
class const GoogleCloudAiplatformV1beta1MeasurementMetricResponse({
  /// The ID of the Metric. The Metric should be defined in StudySpec's Metrics.
  required final pulumi.Input<String> metricId,

  /// The value for this metric.
  required final pulumi.Input<double> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metricId': metricId, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeNumber),
    );
  }
}
