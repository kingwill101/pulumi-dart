// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mltable_job_input_response.dart';
import 'nlp_vertical_featurization_settings_response.dart';
import 'nlp_vertical_limit_settings_response.dart';

/// Text Classification task in AutoML NLP vertical.
/// NLP - Natural Language Processing.
class TextClassificationResponse {
  /// Featurization inputs needed for AutoML job.
  final pulumi.Input<NlpVerticalFeaturizationSettingsResponse?>?
  featurizationSettings;

  /// Execution constraints for AutoMLJob.
  final pulumi.Input<NlpVerticalLimitSettingsResponse?>? limitSettings;

  /// Enum for setting log verbosity.
  final pulumi.Input<String?>? logVerbosity;

  /// Primary metrics for classification tasks.
  final pulumi.Input<String?>? primaryMetric;

  /// Target column name: This is prediction values column.
  /// Also known as label column name in context of classification tasks.
  final pulumi.Input<String?>? targetColumnName;

  /// AutoMLJob Task type.
  /// Expected value is 'TextClassification'.
  final pulumi.Input<String> taskType;

  /// [Required] Training data input.
  final pulumi.Input<MLTableJobInputResponse> trainingData;

  /// Validation data inputs.
  final pulumi.Input<MLTableJobInputResponse?>? validationData;

  /// Creates a new [TextClassificationResponse].
  /// [featurizationSettings] Featurization inputs needed for AutoML job.
  /// [limitSettings] Execution constraints for AutoMLJob.
  /// [logVerbosity] Enum for setting log verbosity.
  /// [primaryMetric] Primary metrics for classification tasks.
  /// [targetColumnName] Target column name: This is prediction values column.
  /// [taskType] AutoMLJob Task type.
  /// [trainingData] [Required] Training data input.
  /// [validationData] Validation data inputs.
  new({
    this.featurizationSettings,
    this.limitSettings,
    pulumi.Input<String?>? logVerbosity,
    pulumi.Input<String?>? primaryMetric,
    this.targetColumnName,
    required this.taskType,
    required this.trainingData,
    this.validationData,
  }) : logVerbosity = logVerbosity ?? pulumi.Input.fromValue('Info'),
       primaryMetric = primaryMetric ?? pulumi.Input.fromValue('Accuracy');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featurizationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NlpVerticalFeaturizationSettingsResponse,
            Map<String, dynamic>
          >(featurizationSettings, (value) => value.toMap()),
      'limitSettings':
          ?pulumi.Input.mapOptionalInputValue<
            NlpVerticalLimitSettingsResponse,
            Map<String, dynamic>
          >(limitSettings, (value) => value.toMap()),
      'logVerbosity': ?logVerbosity,
      'primaryMetric': ?primaryMetric,
      'targetColumnName': ?targetColumnName,
      'taskType': taskType,
      'trainingData':
          pulumi.Input.mapInputValue<
            MLTableJobInputResponse,
            Map<String, dynamic>
          >(trainingData, (value) => value.toMap()),
      'validationData':
          ?pulumi.Input.mapOptionalInputValue<
            MLTableJobInputResponse,
            Map<String, dynamic>
          >(validationData, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featurizationSettings: pulumi.decodeOptionalObjectInput(
        map['featurizationSettings'],
        NlpVerticalFeaturizationSettingsResponse.fromMap,
      ),
      limitSettings: pulumi.decodeOptionalObjectInput(
        map['limitSettings'],
        NlpVerticalLimitSettingsResponse.fromMap,
      ),
      logVerbosity: pulumi.decodeOptionalInput(
        map['logVerbosity'],
        pulumi.decodeString,
      ),
      primaryMetric: pulumi.decodeOptionalInput(
        map['primaryMetric'],
        pulumi.decodeString,
      ),
      targetColumnName: pulumi.decodeOptionalInput(
        map['targetColumnName'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      trainingData: pulumi.decodeObjectInput(
        map['trainingData'],
        MLTableJobInputResponse.fromMap,
      ),
      validationData: pulumi.decodeOptionalObjectInput(
        map['validationData'],
        MLTableJobInputResponse.fromMap,
      ),
    );
  }
}
