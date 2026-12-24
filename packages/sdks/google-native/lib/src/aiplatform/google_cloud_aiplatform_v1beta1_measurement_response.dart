// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_measurement_metric_response.dart';

/// A message representing a Measurement of a Trial. A Measurement contains the Metrics got by executing a Trial using suggested hyperparameter values.
class const GoogleCloudAiplatformV1beta1MeasurementResponse({
  /// Time that the Trial has been running at the point of this Measurement.
  required final pulumi.Input<String> elapsedDuration,

  /// A list of metrics got by evaluating the objective functions using suggested Parameter values.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1MeasurementMetricResponse>
  >
  metrics,

  /// The number of steps the machine learning model has been trained for. Must be non-negative.
  required final pulumi.Input<String> stepCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elapsedDuration': elapsedDuration,
      'metrics':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1MeasurementMetricResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1MeasurementMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stepCount': stepCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elapsedDuration: pulumi.decodeInput(
        map['elapsedDuration'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1MeasurementMetricResponse.fromMap,
        ),
      ),
      stepCount: pulumi.decodeInput(map['stepCount'], pulumi.decodeString),
    );
  }
}
