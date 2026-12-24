// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_built_in_algorithm_output_response.dart';
import 'google_cloud_ml_v1_hyperparameter_output_hyperparameter_metric_response.dart';

/// Represents the result of a single hyperparameter tuning trial from a training job. The TrainingOutput object that is returned on successful completion of a training job with hyperparameter tuning includes a list of HyperparameterOutput objects, one for each successful trial.
class const GoogleCloudMlV1HyperparameterOutputResponse({
  /// All recorded object metrics for this trial. This field is not currently populated.
  required final pulumi.Input<
    List<GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse>
  >
  allMetrics,

  /// Details related to built-in algorithms jobs. Only set for trials of built-in algorithms jobs that have succeeded.
  required final pulumi.Input<GoogleCloudMlV1BuiltInAlgorithmOutputResponse>
  builtInAlgorithmOutput,

  /// End time for the trial.
  required final pulumi.Input<String> endTime,

  /// The final objective metric seen for this trial.
  required final pulumi.Input<
    GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse
  >
  finalMetric,

  /// The hyperparameters given to this trial.
  required final pulumi.Input<Map<String, String>> hyperparameters,

  /// True if the trial is stopped early.
  required final pulumi.Input<bool> isTrialStoppedEarly,

  /// Start time for the trial.
  required final pulumi.Input<String> startTime,

  /// The detailed state of the trial.
  required final pulumi.Input<String> state,

  /// The trial id for these results.
  required final pulumi.Input<String> trialId,

  /// URIs for accessing [interactive shells](https://cloud.google.com/ai-platform/training/docs/monitor-debug-interactive-shell) (one URI for each training node). Only available if this trial is part of a hyperparameter tuning job and the job's training_input.enable_web_access is `true`. The keys are names of each node in the training job; for example, `master-replica-0` for the master node, `worker-replica-0` for the first worker, and `ps-replica-0` for the first parameter server. The values are the URIs for each node's interactive shell.
  required final pulumi.Input<Map<String, String>> webAccessUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allMetrics':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse
            >,
            List<Map<String, dynamic>>
          >(
            allMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'builtInAlgorithmOutput':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1BuiltInAlgorithmOutputResponse,
            Map<String, dynamic>
          >(builtInAlgorithmOutput, (value) => value.toMap()),
      'endTime': endTime,
      'finalMetric':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse,
            Map<String, dynamic>
          >(finalMetric, (value) => value.toMap()),
      'hyperparameters': hyperparameters,
      'isTrialStoppedEarly': isTrialStoppedEarly,
      'startTime': startTime,
      'state': state,
      'trialId': trialId,
      'webAccessUris': webAccessUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allMetrics: pulumi.decodeInput(
        map['allMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse
              .fromMap,
        ),
      ),
      builtInAlgorithmOutput: pulumi.decodeObjectInput(
        map['builtInAlgorithmOutput'],
        GoogleCloudMlV1BuiltInAlgorithmOutputResponse.fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      finalMetric: pulumi.decodeObjectInput(
        map['finalMetric'],
        GoogleCloudMlV1HyperparameterOutputHyperparameterMetricResponse.fromMap,
      ),
      hyperparameters: pulumi.decodeInput(
        map['hyperparameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isTrialStoppedEarly: pulumi.decodeInput(
        map['isTrialStoppedEarly'],
        pulumi.decodeBool,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      trialId: pulumi.decodeInput(map['trialId'], pulumi.decodeString),
      webAccessUris: pulumi.decodeInput(
        map['webAccessUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
