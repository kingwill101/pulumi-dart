// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_custom_model_output_data_config.dart';
import 'get_custom_model_training_data_config.dart';
import 'get_custom_model_training_metric.dart';
import 'get_custom_model_validation_data_config.dart';
import 'get_custom_model_validation_metric.dart';

/// Result data returned by getCustomModel.
class const GetCustomModelResult({
  /// ARN of the base model.
  final String? baseModelArn,

  /// Creation time of the model.
  final String? creationTime,

  /// Hyperparameter values associated with this model.
  final Map<String, String>? hyperparameters,
  final String? id,

  /// Job ARN associated with this model.
  final String? jobArn,

  /// Job name associated with this model.
  final String? jobName,

  /// Key-value mapping of tags for the customization job.
  final Map<String, String>? jobTags,

  /// ARN associated with this model.
  final String? modelArn,
  final String? modelId,

  /// Key used to encrypt the custom model at rest.
  final String? modelKmsKeyArn,

  /// Model name associated with this model.
  final String? modelName,

  /// Key-value mapping of tags for the model.
  final Map<String, String>? modelTags,

  /// Output data configuration associated with this custom model.
  final List<GetCustomModelOutputDataConfig>? outputDataConfigs,
  final String? region,

  /// Information about the training dataset.
  final List<GetCustomModelTrainingDataConfig>? trainingDataConfigs,

  /// Metrics associated with the customization job.
  final List<GetCustomModelTrainingMetric>? trainingMetrics,

  /// Information about the validation dataset.
  final List<GetCustomModelValidationDataConfig>? validationDataConfigs,

  /// Loss metric for each validator that you provided.
  final List<GetCustomModelValidationMetric>? validationMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseModelArn': ?baseModelArn,
      'creationTime': ?creationTime,
      'hyperparameters': ?hyperparameters,
      'id': ?id,
      'jobArn': ?jobArn,
      'jobName': ?jobName,
      'jobTags': ?jobTags,
      'modelArn': ?modelArn,
      'modelId': ?modelId,
      'modelKmsKeyArn': ?modelKmsKeyArn,
      'modelName': ?modelName,
      'modelTags': ?modelTags,
      'outputDataConfigs': ?switch (outputDataConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelOutputDataConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'trainingDataConfigs': ?switch (trainingDataConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelTrainingDataConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'trainingMetrics': ?switch (trainingMetrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelTrainingMetric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validationDataConfigs': ?switch (validationDataConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelValidationDataConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'validationMetrics': ?switch (validationMetrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetCustomModelValidationMetric,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseModelArn: pulumi.decodeOptional(
        map['baseModelArn'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      hyperparameters: pulumi.decodeOptional(
        map['hyperparameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      jobArn: pulumi.decodeOptional(map['jobArn'], pulumi.decodeString),
      jobName: pulumi.decodeOptional(map['jobName'], pulumi.decodeString),
      jobTags: pulumi.decodeOptional(
        map['jobTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      modelArn: pulumi.decodeOptional(map['modelArn'], pulumi.decodeString),
      modelId: pulumi.decodeOptional(map['modelId'], pulumi.decodeString),
      modelKmsKeyArn: pulumi.decodeOptional(
        map['modelKmsKeyArn'],
        pulumi.decodeString,
      ),
      modelName: pulumi.decodeOptional(map['modelName'], pulumi.decodeString),
      modelTags: pulumi.decodeOptional(
        map['modelTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      outputDataConfigs: pulumi.decodeOptional(
        map['outputDataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomModelOutputDataConfig.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      trainingDataConfigs: pulumi.decodeOptional(
        map['trainingDataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomModelTrainingDataConfig.fromMap,
        ),
      ),
      trainingMetrics: pulumi.decodeOptional(
        map['trainingMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomModelTrainingMetric.fromMap,
        ),
      ),
      validationDataConfigs: pulumi.decodeOptional(
        map['validationDataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomModelValidationDataConfig.fromMap,
        ),
      ),
      validationMetrics: pulumi.decodeOptional(
        map['validationMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCustomModelValidationMetric.fromMap,
        ),
      ),
    );
  }
}
