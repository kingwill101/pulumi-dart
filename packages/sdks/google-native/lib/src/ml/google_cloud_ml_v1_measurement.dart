// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_measurement_metric.dart';

/// A message representing a measurement.
class const GoogleCloudMlV1Measurement({
  /// Provides a list of metrics that act as inputs into the objective function.
  final pulumi.Input<List<GoogleCloudMlV1MeasurementMetric>?>? metrics,

  /// The number of steps a machine learning model has been trained for. Must be non-negative.
  final pulumi.Input<String?>? stepCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudMlV1MeasurementMetric>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1MeasurementMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stepCount': ?stepCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1MeasurementMetric.fromMap,
        ),
      ),
      stepCount: pulumi.decodeOptionalInput(
        map['stepCount'],
        pulumi.decodeString,
      ),
    );
  }
}
