// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_ml_v1_parameter_spec_response.dart';

/// Represents a set of hyperparameters to optimize.
class const GoogleCloudMlV1HyperparameterSpecResponse({
  /// Optional. The search algorithm specified for the hyperparameter tuning job. Uses the default AI Platform hyperparameter tuning algorithm if unspecified.
  required final pulumi.Input<String> algorithm,

  /// Optional. Indicates if the hyperparameter tuning job enables auto trial early stopping.
  required final pulumi.Input<bool> enableTrialEarlyStopping,

  /// The type of goal to use for tuning. Available types are `MAXIMIZE` and `MINIMIZE`. Defaults to `MAXIMIZE`.
  required final pulumi.Input<String> goal,

  /// Optional. The TensorFlow summary tag name to use for optimizing trials. For current versions of TensorFlow, this tag name should exactly match what is shown in TensorBoard, including all scopes. For versions of TensorFlow prior to 0.12, this should be only the tag passed to tf.Summary. By default, "training/hptuning/metric" will be used.
  required final pulumi.Input<String> hyperparameterMetricTag,

  /// Optional. The number of failed trials that need to be seen before failing the hyperparameter tuning job. You can specify this field to override the default failing criteria for AI Platform hyperparameter tuning jobs. Defaults to zero, which means the service decides when a hyperparameter job should fail.
  required final pulumi.Input<int> maxFailedTrials,

  /// Optional. The number of training trials to run concurrently. You can reduce the time it takes to perform hyperparameter tuning by adding trials in parallel. However, each trail only benefits from the information gained in completed trials. That means that a trial does not get access to the results of trials running at the same time, which could reduce the quality of the overall optimization. Each trial will use the same scale tier and machine types. Defaults to one.
  required final pulumi.Input<int> maxParallelTrials,

  /// Optional. How many training trials should be attempted to optimize the specified hyperparameters. Defaults to one.
  required final pulumi.Input<int> maxTrials,

  /// The set of parameters to tune.
  required final pulumi.Input<List<GoogleCloudMlV1ParameterSpecResponse>>
  params,

  /// Optional. The prior hyperparameter tuning job id that users hope to continue with. The job id will be used to find the corresponding vizier study guid and resume the study.
  required final pulumi.Input<String> resumePreviousJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithm': algorithm,
      'enableTrialEarlyStopping': enableTrialEarlyStopping,
      'goal': goal,
      'hyperparameterMetricTag': hyperparameterMetricTag,
      'maxFailedTrials': maxFailedTrials,
      'maxParallelTrials': maxParallelTrials,
      'maxTrials': maxTrials,
      'params':
          pulumi.Input.mapInputValue<
            List<GoogleCloudMlV1ParameterSpecResponse>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudMlV1ParameterSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resumePreviousJobId': resumePreviousJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithm: pulumi.decodeInput(map['algorithm'], pulumi.decodeString),
      enableTrialEarlyStopping: pulumi.decodeInput(
        map['enableTrialEarlyStopping'],
        pulumi.decodeBool,
      ),
      goal: pulumi.decodeInput(map['goal'], pulumi.decodeString),
      hyperparameterMetricTag: pulumi.decodeInput(
        map['hyperparameterMetricTag'],
        pulumi.decodeString,
      ),
      maxFailedTrials: pulumi.decodeInput(
        map['maxFailedTrials'],
        pulumi.decodeInt,
      ),
      maxParallelTrials: pulumi.decodeInput(
        map['maxParallelTrials'],
        pulumi.decodeInt,
      ),
      maxTrials: pulumi.decodeInput(map['maxTrials'], pulumi.decodeInt),
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudMlV1ParameterSpecResponse.fromMap,
        ),
      ),
      resumePreviousJobId: pulumi.decodeInput(
        map['resumePreviousJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
