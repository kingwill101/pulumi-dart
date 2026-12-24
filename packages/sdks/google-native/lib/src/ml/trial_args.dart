// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_measurement.dart';
import 'google_cloud_ml_v1_trial_parameter.dart';
import 'trial_state.dart';

/// {@template pulumi_ml_v1_trial_args_doc}
/// The set of arguments for Trial.
/// {@endtemplate}
/// {@macro pulumi_ml_v1_trial_args_doc}
class const TrialArgs({
  /// The final measurement containing the objective value.
  final pulumi.Input<GoogleCloudMlV1Measurement?>? finalMeasurement,
  final pulumi.Input<String?>? location,

  /// A list of measurements that are strictly lexicographically ordered by their induced tuples (steps, elapsed_time). These are used for early stopping computations.
  final pulumi.Input<List<GoogleCloudMlV1Measurement>?>? measurements,

  /// The parameters of the trial.
  final pulumi.Input<List<GoogleCloudMlV1TrialParameter>?>? parameters,
  final pulumi.Input<String?>? project,

  /// The detailed state of a trial.
  final pulumi.Input<TrialState?>? state,
  required final pulumi.Input<String> studyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'finalMeasurement':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudMlV1Measurement,
            Map<String, dynamic>
          >(finalMeasurement, (value) => value.toMap()),
      'location': ?location,
      'measurements':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudMlV1Measurement>,
            List<Map<String, dynamic>>
          >(
            measurements,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1Measurement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudMlV1TrialParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1TrialParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'state': ?pulumi.Input.mapOptionalInputValue<TrialState, String>(
        state,
        (value) => value.wireValue,
      ),
      'studyId': studyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      finalMeasurement: pulumi.decodeOptionalObjectInput(
        map['finalMeasurement'],
        GoogleCloudMlV1Measurement.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      measurements: pulumi.decodeOptionalInput(
        map['measurements'],
        (value) =>
            pulumi.decodeObjectList(value, GoogleCloudMlV1Measurement.fromMap),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1TrialParameter.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(map['state'], TrialState.fromValue),
      studyId: pulumi.decodeInput(map['studyId'], pulumi.decodeString),
    );
  }
}
