// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_built_in_algorithm_output_response.dart';
import 'google_cloud_ml_v1_hyperparameter_output_response.dart';

/// Represents results of a training job. Output only.
class const GoogleCloudMlV1TrainingOutputResponse({
  /// Details related to built-in algorithms jobs. Only set for built-in algorithms jobs.
  required final pulumi.Input<GoogleCloudMlV1BuiltInAlgorithmOutputResponse>
  builtInAlgorithmOutput,

  /// The number of hyperparameter tuning trials that completed successfully. Only set for hyperparameter tuning jobs.
  required final pulumi.Input<String> completedTrialCount,

  /// The amount of ML units consumed by the job.
  required final pulumi.Input<double> consumedMLUnits,

  /// The TensorFlow summary tag name used for optimizing hyperparameter tuning trials. See [`HyperparameterSpec.hyperparameterMetricTag`](#HyperparameterSpec.FIELDS.hyperparameter_metric_tag) for more information. Only set for hyperparameter tuning jobs.
  required final pulumi.Input<String> hyperparameterMetricTag,

  /// Whether this job is a built-in Algorithm job.
  required final pulumi.Input<bool> isBuiltInAlgorithmJob,

  /// Whether this job is a hyperparameter tuning job.
  required final pulumi.Input<bool> isHyperparameterTuningJob,

  /// Results for individual Hyperparameter trials. Only set for hyperparameter tuning jobs.
  required final pulumi.Input<List<GoogleCloudMlV1HyperparameterOutputResponse>>
  trials,

  /// URIs for accessing [interactive shells](https://cloud.google.com/ai-platform/training/docs/monitor-debug-interactive-shell) (one URI for each training node). Only available if training_input.enable_web_access is `true`. The keys are names of each node in the training job; for example, `master-replica-0` for the master node, `worker-replica-0` for the first worker, and `ps-replica-0` for the first parameter server. The values are the URIs for each node's interactive shell.
  required final pulumi.Input<Map<String, String>> webAccessUris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInAlgorithmOutput':
          pulumi.Input.mapInputValue<
            GoogleCloudMlV1BuiltInAlgorithmOutputResponse,
            Map<String, dynamic>
          >(builtInAlgorithmOutput, (value) => value.toMap()),
      'completedTrialCount': completedTrialCount,
      'consumedMLUnits': consumedMLUnits,
      'hyperparameterMetricTag': hyperparameterMetricTag,
      'isBuiltInAlgorithmJob': isBuiltInAlgorithmJob,
      'isHyperparameterTuningJob': isHyperparameterTuningJob,
      'trials':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1HyperparameterOutputResponse>,
            List<Map<String, dynamic>>
          >(
            trials,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1HyperparameterOutputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'webAccessUris': webAccessUris,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInAlgorithmOutput: pulumi.decodeObjectInput(
        map['builtInAlgorithmOutput'],
        GoogleCloudMlV1BuiltInAlgorithmOutputResponse.fromMap,
      ),
      completedTrialCount: pulumi.decodeInput(
        map['completedTrialCount'],
        pulumi.decodeString,
      ),
      consumedMLUnits: pulumi.decodeInput(
        map['consumedMLUnits'],
        pulumi.decodeNumber,
      ),
      hyperparameterMetricTag: pulumi.decodeInput(
        map['hyperparameterMetricTag'],
        pulumi.decodeString,
      ),
      isBuiltInAlgorithmJob: pulumi.decodeInput(
        map['isBuiltInAlgorithmJob'],
        pulumi.decodeBool,
      ),
      isHyperparameterTuningJob: pulumi.decodeInput(
        map['isHyperparameterTuningJob'],
        pulumi.decodeBool,
      ),
      trials: pulumi.decodeInput(
        map['trials'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1HyperparameterOutputResponse.fromMap,
        ),
      ),
      webAccessUris: pulumi.decodeInput(
        map['webAccessUris'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
