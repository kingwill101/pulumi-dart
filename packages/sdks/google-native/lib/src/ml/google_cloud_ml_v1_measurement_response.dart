// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_measurement_metric_response.dart';

/// A message representing a measurement.
class const GoogleCloudMlV1MeasurementResponse({
  /// Time that the trial has been running at the point of this measurement.
  required final pulumi.Input<String> elapsedTime,

  /// Provides a list of metrics that act as inputs into the objective function.
  required final pulumi.Input<List<GoogleCloudMlV1MeasurementMetricResponse>>
  metrics,

  /// The number of steps a machine learning model has been trained for. Must be non-negative.
  required final pulumi.Input<String> stepCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elapsedTime': elapsedTime,
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1MeasurementMetricResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1MeasurementMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stepCount': stepCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elapsedTime: pulumi.decodeInput(map['elapsedTime'], pulumi.decodeString),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1MeasurementMetricResponse.fromMap,
        ),
      ),
      stepCount: pulumi.decodeInput(map['stepCount'], pulumi.decodeString),
    );
  }
}
