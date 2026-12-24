// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stack_ensemble_settings_response.dart';

/// Classification Training related configuration.
class ClassificationTrainingSettingsResponse {
  /// Allowed models for classification task.
  final pulumi.Input<List<String>?>? allowedTrainingAlgorithms;

  /// Blocked models for classification task.
  final pulumi.Input<List<String>?>? blockedTrainingAlgorithms;

  /// Enable recommendation of DNN models.
  final pulumi.Input<bool?>? enableDnnTraining;

  /// Flag to turn on explainability on best model.
  final pulumi.Input<bool?>? enableModelExplainability;

  /// Flag for enabling onnx compatible models.
  final pulumi.Input<bool?>? enableOnnxCompatibleModels;

  /// Enable stack ensemble run.
  final pulumi.Input<bool?>? enableStackEnsemble;

  /// Enable voting ensemble run.
  final pulumi.Input<bool?>? enableVoteEnsemble;

  /// During VotingEnsemble and StackEnsemble model generation, multiple fitted models from the previous child runs are downloaded.
  /// Configure this parameter with a higher value than 300 secs, if more time is needed.
  final pulumi.Input<String?>? ensembleModelDownloadTimeout;

  /// Stack ensemble settings for stack ensemble run.
  final pulumi.Input<StackEnsembleSettingsResponse?>? stackEnsembleSettings;

  /// Creates a new [ClassificationTrainingSettingsResponse].
  /// [allowedTrainingAlgorithms] Allowed models for classification task.
  /// [blockedTrainingAlgorithms] Blocked models for classification task.
  /// [enableDnnTraining] Enable recommendation of DNN models.
  /// [enableModelExplainability] Flag to turn on explainability on best model.
  /// [enableOnnxCompatibleModels] Flag for enabling onnx compatible models.
  /// [enableStackEnsemble] Enable stack ensemble run.
  /// [enableVoteEnsemble] Enable voting ensemble run.
  /// [ensembleModelDownloadTimeout] During VotingEnsemble and StackEnsemble model generation, multiple fitted models from the previous child runs are downloaded.
  /// [stackEnsembleSettings] Stack ensemble settings for stack ensemble run.
  new({
    this.allowedTrainingAlgorithms,
    this.blockedTrainingAlgorithms,
    pulumi.Input<bool?>? enableDnnTraining,
    pulumi.Input<bool?>? enableModelExplainability,
    pulumi.Input<bool?>? enableOnnxCompatibleModels,
    pulumi.Input<bool?>? enableStackEnsemble,
    pulumi.Input<bool?>? enableVoteEnsemble,
    pulumi.Input<String?>? ensembleModelDownloadTimeout,
    this.stackEnsembleSettings,
  }) : enableDnnTraining = enableDnnTraining ?? pulumi.Input.fromValue(false),
       enableModelExplainability =
           enableModelExplainability ?? pulumi.Input.fromValue(true),
       enableOnnxCompatibleModels =
           enableOnnxCompatibleModels ?? pulumi.Input.fromValue(false),
       enableStackEnsemble =
           enableStackEnsemble ?? pulumi.Input.fromValue(true),
       enableVoteEnsemble = enableVoteEnsemble ?? pulumi.Input.fromValue(true),
       ensembleModelDownloadTimeout =
           ensembleModelDownloadTimeout ?? pulumi.Input.fromValue('PT5M');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedTrainingAlgorithms': ?allowedTrainingAlgorithms,
      'blockedTrainingAlgorithms': ?blockedTrainingAlgorithms,
      'enableDnnTraining': ?enableDnnTraining,
      'enableModelExplainability': ?enableModelExplainability,
      'enableOnnxCompatibleModels': ?enableOnnxCompatibleModels,
      'enableStackEnsemble': ?enableStackEnsemble,
      'enableVoteEnsemble': ?enableVoteEnsemble,
      'ensembleModelDownloadTimeout': ?ensembleModelDownloadTimeout,
      'stackEnsembleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StackEnsembleSettingsResponse,
            Map<String, dynamic>
          >(stackEnsembleSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedTrainingAlgorithms: pulumi.decodeOptionalInput(
        map['allowedTrainingAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blockedTrainingAlgorithms: pulumi.decodeOptionalInput(
        map['blockedTrainingAlgorithms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableDnnTraining: pulumi.decodeOptionalInput(
        map['enableDnnTraining'],
        pulumi.decodeBool,
      ),
      enableModelExplainability: pulumi.decodeOptionalInput(
        map['enableModelExplainability'],
        pulumi.decodeBool,
      ),
      enableOnnxCompatibleModels: pulumi.decodeOptionalInput(
        map['enableOnnxCompatibleModels'],
        pulumi.decodeBool,
      ),
      enableStackEnsemble: pulumi.decodeOptionalInput(
        map['enableStackEnsemble'],
        pulumi.decodeBool,
      ),
      enableVoteEnsemble: pulumi.decodeOptionalInput(
        map['enableVoteEnsemble'],
        pulumi.decodeBool,
      ),
      ensembleModelDownloadTimeout: pulumi.decodeOptionalInput(
        map['ensembleModelDownloadTimeout'],
        pulumi.decodeString,
      ),
      stackEnsembleSettings: pulumi.decodeOptionalObjectInput(
        map['stackEnsembleSettings'],
        StackEnsembleSettingsResponse.fromMap,
      ),
    );
  }
}
