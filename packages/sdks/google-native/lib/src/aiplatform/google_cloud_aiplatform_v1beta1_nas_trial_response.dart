// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_measurement_response.dart';

/// Represents a uCAIP NasJob trial.
class const GoogleCloudAiplatformV1beta1NasTrialResponse({
  /// Time when the NasTrial's status changed to `SUCCEEDED` or `INFEASIBLE`.
  required final pulumi.Input<String> endTime,

  /// The final measurement containing the objective value.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1MeasurementResponse>
  finalMeasurement,

  /// Time when the NasTrial was started.
  required final pulumi.Input<String> startTime,

  /// The detailed state of the NasTrial.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': endTime,
      'finalMeasurement':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1MeasurementResponse,
            Map<String, dynamic>
          >(finalMeasurement, (value) => value.toMap()),
      'startTime': startTime,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      finalMeasurement: pulumi.decodeObjectInput(
        map['finalMeasurement'],
        GoogleCloudAiplatformV1beta1MeasurementResponse.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
