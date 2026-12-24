// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_measurement_response.dart';
import 'google_cloud_ml_v1_trial_parameter_response.dart';

/// Result data returned by getTrial.
class const GetTrialResult({
  /// The identifier of the client that originally requested this trial.
  final String? clientId,

  /// Time at which the trial's status changed to COMPLETED.
  final String? endTime,

  /// The final measurement containing the objective value.
  final GoogleCloudMlV1MeasurementResponse? finalMeasurement,

  /// A human readable string describing why the trial is infeasible. This should only be set if trial_infeasible is true.
  final String? infeasibleReason,

  /// A list of measurements that are strictly lexicographically ordered by their induced tuples (steps, elapsed_time). These are used for early stopping computations.
  final List<GoogleCloudMlV1MeasurementResponse>? measurements,

  /// Name of the trial assigned by the service.
  final String? name,

  /// The parameters of the trial.
  final List<GoogleCloudMlV1TrialParameterResponse>? parameters,

  /// Time at which the trial was started.
  final String? startTime,

  /// The detailed state of a trial.
  final String? state,

  /// If true, the parameters in this trial are not attempted again.
  final bool? trialInfeasible,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'endTime': ?endTime,
      'finalMeasurement': ?finalMeasurement?.toMap(),
      'infeasibleReason': ?infeasibleReason,
      'measurements': ?switch (measurements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudMlV1MeasurementResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudMlV1TrialParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startTime': ?startTime,
      'state': ?state,
      'trialInfeasible': ?trialInfeasible,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      finalMeasurement: pulumi.decodeNullableObject(
        map['finalMeasurement'],
        GoogleCloudMlV1MeasurementResponse.fromMap,
      ),
      infeasibleReason: pulumi.decodeOptional(
        map['infeasibleReason'],
        pulumi.decodeString,
      ),
      measurements: pulumi.decodeOptional(
        map['measurements'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1MeasurementResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1TrialParameterResponse.fromMap,
        ),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      trialInfeasible: pulumi.decodeOptional(
        map['trialInfeasible'],
        pulumi.decodeBool,
      ),
    );
  }
}
