// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_model_output_data_config.dart';
import 'custom_model_timeouts.dart';
import 'custom_model_training_data_config.dart';
import 'custom_model_validation_data_config.dart';
import 'custom_model_vpc_config.dart';

/// {@template pulumi_bedrock_custom_model_custom_model_args_doc}
/// The set of arguments for CustomModel.
/// {@endtemplate}
/// {@macro pulumi_bedrock_custom_model_custom_model_args_doc}
class const CustomModelArgs({
  /// ARN of the base model.
  required final pulumi.Input<String> baseModelIdentifier,

  /// Key ARN used to encrypt the custom model at rest.
  final pulumi.Input<String?>? customModelKmsKeyId,

  /// Name for the custom model.
  required final pulumi.Input<String> customModelName,

  /// Customization type. Valid values: `FINE_TUNING`, `CONTINUED_PRE_TRAINING`.
  final pulumi.Input<String?>? customizationType,

  /// [Parameters](https://docs.aws.amazon.com/bedrock/latest/userguide/custom-models-hp.html) related to tuning the model.
  required final pulumi.Input<Map<String, String>> hyperparameters,

  /// Name for the customization job.
  required final pulumi.Input<String> jobName,

  /// S3 location for the output data. See `outputDataConfig` below.
  required final pulumi.Input<CustomModelOutputDataConfig> outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM role that Bedrock can assume to perform tasks on your behalf.
  required final pulumi.Input<String> roleArn,

  /// Map of tags to assign to the customization job and custom model. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<CustomModelTimeouts?>? timeouts,

  /// Information about the training dataset. See `trainingDataConfig` below.
  required final pulumi.Input<CustomModelTrainingDataConfig> trainingDataConfig,

  /// Information about the validation dataset. See `validationDataConfig` below.
  final pulumi.Input<CustomModelValidationDataConfig?>? validationDataConfig,

  /// Configuration parameters for the private VPC that contains the resources you are using for this job. See `vpcConfig` below.
  final pulumi.Input<CustomModelVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseModelIdentifier': baseModelIdentifier,
      'customModelKmsKeyId': ?customModelKmsKeyId,
      'customModelName': customModelName,
      'customizationType': ?customizationType,
      'hyperparameters': hyperparameters,
      'jobName': jobName,
      'outputDataConfig':
          pulumi.Input.mapInputValue<
            CustomModelOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trainingDataConfig':
          pulumi.Input.mapInputValue<
            CustomModelTrainingDataConfig,
            Map<String, dynamic>
          >(trainingDataConfig, (value) => value.toMap()),
      'validationDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelValidationDataConfig,
            Map<String, dynamic>
          >(validationDataConfig, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CustomModelVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseModelIdentifier: pulumi.decodeInput(
        map['baseModelIdentifier'],
        pulumi.decodeString,
      ),
      customModelKmsKeyId: pulumi.decodeOptionalInput(
        map['customModelKmsKeyId'],
        pulumi.decodeString,
      ),
      customModelName: pulumi.decodeInput(
        map['customModelName'],
        pulumi.decodeString,
      ),
      customizationType: pulumi.decodeOptionalInput(
        map['customizationType'],
        pulumi.decodeString,
      ),
      hyperparameters: pulumi.decodeInput(
        map['hyperparameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      outputDataConfig: pulumi.decodeObjectInput(
        map['outputDataConfig'],
        CustomModelOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CustomModelTimeouts.fromMap,
      ),
      trainingDataConfig: pulumi.decodeObjectInput(
        map['trainingDataConfig'],
        CustomModelTrainingDataConfig.fromMap,
      ),
      validationDataConfig: pulumi.decodeOptionalObjectInput(
        map['validationDataConfig'],
        CustomModelValidationDataConfig.fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        CustomModelVpcConfig.fromMap,
      ),
    );
  }
}
