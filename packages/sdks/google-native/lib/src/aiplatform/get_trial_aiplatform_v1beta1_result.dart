// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_measurement_response.dart';
import 'google_cloud_aiplatform_v1beta1_trial_parameter_response.dart';

/// Result data returned by getTrial.
class const GetTrialAiplatformV1beta1Result({
  /// The identifier of the client that originally requested this Trial. Each client is identified by a unique client_id. When a client asks for a suggestion, Vertex AI Vizier will assign it a Trial. The client should evaluate the Trial, complete it, and report back to Vertex AI Vizier. If suggestion is asked again by same client_id before the Trial is completed, the same Trial will be returned. Multiple clients with different client_ids can ask for suggestions simultaneously, each of them will get their own Trial.
  final String? clientId,

  /// The CustomJob name linked to the Trial. It's set for a HyperparameterTuningJob's Trial.
  final String? customJob,

  /// Time when the Trial's status changed to `SUCCEEDED` or `INFEASIBLE`.
  final String? endTime,

  /// The final measurement containing the objective value.
  final GoogleCloudAiplatformV1beta1MeasurementResponse? finalMeasurement,

  /// A human readable string describing why the Trial is infeasible. This is set only if Trial state is `INFEASIBLE`.
  final String? infeasibleReason,

  /// A list of measurements that are strictly lexicographically ordered by their induced tuples (steps, elapsed_duration). These are used for early stopping computations.
  final List<GoogleCloudAiplatformV1beta1MeasurementResponse>? measurements,

  /// Resource name of the Trial assigned by the service.
  final String? name,

  /// The parameters of the Trial.
  final List<GoogleCloudAiplatformV1beta1TrialParameterResponse>? parameters,

  /// Time when the Trial was started.
  final String? startTime,

  /// The detailed state of the Trial.
  final String? state,

  /// URIs for accessing [interactive shells](https://cloud.google.com/vertex-ai/docs/training/monitor-debug-interactive-shell) (one URI for each training node). Only available if this trial is part of a HyperparameterTuningJob and the job's trial_job_spec.enable_web_access field is `true`. The keys are names of each node used for the trial; for example, `workerpool0-0` for the primary node, `workerpool1-0` for the first node in the second worker pool, and `workerpool1-1` for the second node in the second worker pool. The values are the URIs for each node's interactive shell.
  final Map<String, String>? webAccessUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'customJob': ?customJob,
      'endTime': ?endTime,
      'finalMeasurement': ?finalMeasurement?.toMap(),
      'infeasibleReason': ?infeasibleReason,
      'measurements': ?switch (measurements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1MeasurementResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudAiplatformV1beta1TrialParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startTime': ?startTime,
      'state': ?state,
      'webAccessUris': ?webAccessUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      customJob: pulumi.decodeOptional(map['customJob'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      finalMeasurement: pulumi.decodeNullableObject(
        map['finalMeasurement'],
        GoogleCloudAiplatformV1beta1MeasurementResponse.fromMap,
      ),
      infeasibleReason: pulumi.decodeOptional(
        map['infeasibleReason'],
        pulumi.decodeString,
      ),
      measurements: pulumi.decodeOptional(
        map['measurements'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1MeasurementResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1TrialParameterResponse.fromMap,
        ),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      webAccessUris: pulumi.decodeOptional(
        map['webAccessUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
