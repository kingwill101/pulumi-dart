// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_algorithm_specification.dart';
import 'hyper_parameter_tuning_job_training_job_definition_checkpoint_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_hyper_parameter_ranges.dart';
import 'hyper_parameter_tuning_job_training_job_definition_hyper_parameter_tuning_resource_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_input_data_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_output_data_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_resource_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_retry_strategy.dart';
import 'hyper_parameter_tuning_job_training_job_definition_stopping_condition.dart';
import 'hyper_parameter_tuning_job_training_job_definition_tuning_objective.dart';
import 'hyper_parameter_tuning_job_training_job_definition_vpc_config.dart';

class const HyperParameterTuningJobTrainingJobDefinition({
  /// Algorithm settings. See `algorithmSpecification`.
  required final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecification
  >
  algorithmSpecification,

  /// Checkpoint output location. See `checkpointConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionCheckpointConfig?
  >?
  checkpointConfig,

  /// Name for this definition.
  final pulumi.Input<String?>? definitionName,

  /// Whether to encrypt traffic between containers.
  final pulumi.Input<bool?>? enableInterContainerTrafficEncryption,

  /// Whether to use managed spot training.
  final pulumi.Input<bool?>? enableManagedSpotTraining,

  /// Whether to isolate network access for containers.
  final pulumi.Input<bool?>? enableNetworkIsolation,

  /// Map of environment variables.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Hyperparameter ranges for this definition. See `parameterRanges`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionHyperParameterRanges?
  >?
  hyperParameterRanges,

  /// Tuning resource settings. See `hyperParameterTuningResourceConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfig?
  >?
  hyperParameterTuningResourceConfig,

  /// Input data channels. See `inputDataConfig`.
  final pulumi.Input<
    List<HyperParameterTuningJobTrainingJobDefinitionInputDataConfig>?
  >?
  inputDataConfigs,

  /// Output data settings. See `outputDataConfig`.
  required final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionOutputDataConfig
  >
  outputDataConfig,

  /// Training resources. See `resourceConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionResourceConfig?
  >?
  resourceConfig,

  /// Retry settings. See `retryStrategy`.
  final pulumi.Input<
    List<HyperParameterTuningJobTrainingJobDefinitionRetryStrategy>?
  >?
  retryStrategies,

  /// IAM role ARN used by SageMaker AI.
  required final pulumi.Input<String> roleArn,

  /// Map of fixed hyperparameters.
  final pulumi.Input<Map<String, String>?>? staticHyperParameters,

  /// Stopping settings. See `stoppingCondition`.
  required final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionStoppingCondition
  >
  stoppingCondition,

  /// Objective for this training definition. See `tuningObjective`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionTuningObjective?
  >?
  tuningObjective,

  /// VPC settings. See `vpcConfig`.
  final pulumi.Input<HyperParameterTuningJobTrainingJobDefinitionVpcConfig?>?
  vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithmSpecification':
          pulumi.Input.mapInputValue<
            HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecification,
            Map<String, dynamic>
          >(algorithmSpecification, (value) => value.toMap()),
      'checkpointConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionCheckpointConfig,
            Map<String, dynamic>
          >(checkpointConfig, (value) => value.toMap()),
      'definitionName': ?definitionName,
      'enableInterContainerTrafficEncryption':
          ?enableInterContainerTrafficEncryption,
      'enableManagedSpotTraining': ?enableManagedSpotTraining,
      'enableNetworkIsolation': ?enableNetworkIsolation,
      'environment': ?environment,
      'hyperParameterRanges':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionHyperParameterRanges,
            Map<String, dynamic>
          >(hyperParameterRanges, (value) => value.toMap()),
      'hyperParameterTuningResourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfig,
            Map<String, dynamic>
          >(hyperParameterTuningResourceConfig, (value) => value.toMap()),
      'inputDataConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperParameterTuningJobTrainingJobDefinitionInputDataConfig>,
            List<Map<String, dynamic>>
          >(
            inputDataConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionInputDataConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputDataConfig':
          pulumi.Input.mapInputValue<
            HyperParameterTuningJobTrainingJobDefinitionOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'resourceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionResourceConfig,
            Map<String, dynamic>
          >(resourceConfig, (value) => value.toMap()),
      'retryStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperParameterTuningJobTrainingJobDefinitionRetryStrategy>,
            List<Map<String, dynamic>>
          >(
            retryStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionRetryStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'roleArn': roleArn,
      'staticHyperParameters': ?staticHyperParameters,
      'stoppingCondition':
          pulumi.Input.mapInputValue<
            HyperParameterTuningJobTrainingJobDefinitionStoppingCondition,
            Map<String, dynamic>
          >(stoppingCondition, (value) => value.toMap()),
      'tuningObjective':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionTuningObjective,
            Map<String, dynamic>
          >(tuningObjective, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithmSpecification: pulumi.decodeObjectInput(
        map['algorithmSpecification'],
        HyperParameterTuningJobTrainingJobDefinitionAlgorithmSpecification
            .fromMap,
      ),
      checkpointConfig: pulumi.decodeOptionalObjectInput(
        map['checkpointConfig'],
        HyperParameterTuningJobTrainingJobDefinitionCheckpointConfig.fromMap,
      ),
      definitionName: pulumi.decodeOptionalInput(
        map['definitionName'],
        pulumi.decodeString,
      ),
      enableInterContainerTrafficEncryption: pulumi.decodeOptionalInput(
        map['enableInterContainerTrafficEncryption'],
        pulumi.decodeBool,
      ),
      enableManagedSpotTraining: pulumi.decodeOptionalInput(
        map['enableManagedSpotTraining'],
        pulumi.decodeBool,
      ),
      enableNetworkIsolation: pulumi.decodeOptionalInput(
        map['enableNetworkIsolation'],
        pulumi.decodeBool,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hyperParameterRanges: pulumi.decodeOptionalObjectInput(
        map['hyperParameterRanges'],
        HyperParameterTuningJobTrainingJobDefinitionHyperParameterRanges
            .fromMap,
      ),
      hyperParameterTuningResourceConfig: pulumi.decodeOptionalObjectInput(
        map['hyperParameterTuningResourceConfig'],
        HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfig
            .fromMap,
      ),
      inputDataConfigs: pulumi.decodeOptionalInput(
        map['inputDataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinitionInputDataConfig.fromMap,
        ),
      ),
      outputDataConfig: pulumi.decodeObjectInput(
        map['outputDataConfig'],
        HyperParameterTuningJobTrainingJobDefinitionOutputDataConfig.fromMap,
      ),
      resourceConfig: pulumi.decodeOptionalObjectInput(
        map['resourceConfig'],
        HyperParameterTuningJobTrainingJobDefinitionResourceConfig.fromMap,
      ),
      retryStrategies: pulumi.decodeOptionalInput(
        map['retryStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinitionRetryStrategy.fromMap,
        ),
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      staticHyperParameters: pulumi.decodeOptionalInput(
        map['staticHyperParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      stoppingCondition: pulumi.decodeObjectInput(
        map['stoppingCondition'],
        HyperParameterTuningJobTrainingJobDefinitionStoppingCondition.fromMap,
      ),
      tuningObjective: pulumi.decodeOptionalObjectInput(
        map['tuningObjective'],
        HyperParameterTuningJobTrainingJobDefinitionTuningObjective.fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        HyperParameterTuningJobTrainingJobDefinitionVpcConfig.fromMap,
      ),
    );
  }
}
