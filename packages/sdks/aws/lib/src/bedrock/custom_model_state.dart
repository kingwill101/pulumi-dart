// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_model_output_data_config.dart';
import 'custom_model_timeouts.dart';
import 'custom_model_training_data_config.dart';
import 'custom_model_training_metric.dart';
import 'custom_model_validation_data_config.dart';
import 'custom_model_validation_metric.dart';
import 'custom_model_vpc_config.dart';

/// Input properties used for looking up and filtering CustomModel resources.
class const CustomModelState({
  /// ARN of the base model.
  final pulumi.Input<String?>? baseModelIdentifier,

  /// ARN of the output model.
  final pulumi.Input<String?>? customModelArn,

  /// Key ARN used to encrypt the custom model at rest.
  final pulumi.Input<String?>? customModelKmsKeyId,

  /// Name for the custom model.
  final pulumi.Input<String?>? customModelName,

  /// Customization type. Valid values: `FINE_TUNING`, `CONTINUED_PRE_TRAINING`.
  final pulumi.Input<String?>? customizationType,

  /// [Parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models-hp.html) related to tuning the model.
  final pulumi.Input<Map<String, String>?>? hyperparameters,

  /// ARN of the customization job.
  final pulumi.Input<String?>? jobArn,

  /// Name for the customization job.
  final pulumi.Input<String?>? jobName,

  /// Status of the customization job. A successful job transitions from `InProgress` to `Completed` when the output model is ready to use.
  final pulumi.Input<String?>? jobStatus,

  /// S3 location for the output data. See `outputDataConfig` below.
  final pulumi.Input<CustomModelOutputDataConfig?>? outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role that Bedrock can assume to perform tasks on your behalf.
  final pulumi.Input<String?>? roleArn,

  /// Map of tags to assign to the customization job and custom model. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CustomModelTimeouts?>? timeouts,

  /// Information about the training dataset. See `trainingDataConfig` below.
  final pulumi.Input<CustomModelTrainingDataConfig?>? trainingDataConfig,

  /// Metrics associated with the customization job.
  final pulumi.Input<List<CustomModelTrainingMetric>?>? trainingMetrics,

  /// Information about the validation dataset. See `validationDataConfig` below.
  final pulumi.Input<CustomModelValidationDataConfig?>? validationDataConfig,

  /// Loss metric for each validator that you provided.
  final pulumi.Input<List<CustomModelValidationMetric>?>? validationMetrics,

  /// Configuration parameters for the private VPC that contains the resources you are using for this job. See `vpcConfig` below.
  final pulumi.Input<CustomModelVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseModelIdentifier': ?baseModelIdentifier,
      'customModelArn': ?customModelArn,
      'customModelKmsKeyId': ?customModelKmsKeyId,
      'customModelName': ?customModelName,
      'customizationType': ?customizationType,
      'hyperparameters': ?hyperparameters,
      'jobArn': ?jobArn,
      'jobName': ?jobName,
      'jobStatus': ?jobStatus,
      'outputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trainingDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelTrainingDataConfig,
            Map<String, dynamic>
          >(trainingDataConfig, (value) => value.toMap()),
      'trainingMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomModelTrainingMetric>,
            List<Map<String, dynamic>>
          >(
            trainingMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  CustomModelTrainingMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelValidationDataConfig,
            Map<String, dynamic>
          >(validationDataConfig, (value) => value.toMap()),
      'validationMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomModelValidationMetric>,
            List<Map<String, dynamic>>
          >(
            validationMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  CustomModelValidationMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseModelIdentifier: pulumi.decodeOptionalInput(
        map['baseModelIdentifier'],
        pulumi.decodeString,
      ),
      customModelArn: pulumi.decodeOptionalInput(
        map['customModelArn'],
        pulumi.decodeString,
      ),
      customModelKmsKeyId: pulumi.decodeOptionalInput(
        map['customModelKmsKeyId'],
        pulumi.decodeString,
      ),
      customModelName: pulumi.decodeOptionalInput(
        map['customModelName'],
        pulumi.decodeString,
      ),
      customizationType: pulumi.decodeOptionalInput(
        map['customizationType'],
        pulumi.decodeString,
      ),
      hyperparameters: pulumi.decodeOptionalInput(
        map['hyperparameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      jobArn: pulumi.decodeOptionalInput(map['jobArn'], pulumi.decodeString),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      jobStatus: pulumi.decodeOptionalInput(
        map['jobStatus'],
        pulumi.decodeString,
      ),
      outputDataConfig: pulumi.decodeOptionalObjectInput(
        map['outputDataConfig'],
        CustomModelOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CustomModelTimeouts.fromMap,
      ),
      trainingDataConfig: pulumi.decodeOptionalObjectInput(
        map['trainingDataConfig'],
        CustomModelTrainingDataConfig.fromMap,
      ),
      trainingMetrics: pulumi.decodeOptionalInput(
        map['trainingMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, CustomModelTrainingMetric.fromMap),
      ),
      validationDataConfig: pulumi.decodeOptionalObjectInput(
        map['validationDataConfig'],
        CustomModelValidationDataConfig.fromMap,
      ),
      validationMetrics: pulumi.decodeOptionalInput(
        map['validationMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, CustomModelValidationMetric.fromMap),
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        CustomModelVpcConfig.fromMap,
      ),
    );
  }
}
