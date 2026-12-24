// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition_input_data_config.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_output_data_config.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_resource_config.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_stopping_condition.dart';

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinition({
  /// Hyperparameters to pass to the training job.
  final pulumi.Input<Map<String, String>?>? hyperParameters,

  /// Input channel configuration for the validation training job. See Input Data Config.
  required final pulumi.Input<
    List<
      AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfig
    >
  >
  inputDataConfigs,

  /// Output configuration for the validation training job. See Output Data Config.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionOutputDataConfig
  >
  outputDataConfig,

  /// Resource configuration for the validation training job. See Resource Config.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfig
  >
  resourceConfig,

  /// Stopping condition for the validation training job. See Stopping Condition.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionStoppingCondition
  >
  stoppingCondition,

  /// Input mode for the validation training job. Allowed values are: `Pipe`, `File`, and `FastFile`.
  required final pulumi.Input<String> trainingInputMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hyperParameters': ?hyperParameters,
      'inputDataConfigs':
          pulumi.Input.mapInputValue<
            List<
              AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfig
            >,
            List<Map<String, dynamic>>
          >(
            inputDataConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputDataConfig':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'resourceConfig':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfig,
            Map<String, dynamic>
          >(resourceConfig, (value) => value.toMap()),
      'stoppingCondition':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionStoppingCondition,
            Map<String, dynamic>
          >(stoppingCondition, (value) => value.toMap()),
      'trainingInputMode': trainingInputMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hyperParameters: pulumi.decodeOptionalInput(
        map['hyperParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      inputDataConfigs: pulumi.decodeInput(
        map['inputDataConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfig
              .fromMap,
        ),
      ),
      outputDataConfig: pulumi.decodeObjectInput(
        map['outputDataConfig'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionOutputDataConfig
            .fromMap,
      ),
      resourceConfig: pulumi.decodeObjectInput(
        map['resourceConfig'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfig
            .fromMap,
      ),
      stoppingCondition: pulumi.decodeObjectInput(
        map['stoppingCondition'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionStoppingCondition
            .fromMap,
      ),
      trainingInputMode: pulumi.decodeInput(
        map['trainingInputMode'],
        pulumi.decodeString,
      ),
    );
  }
}
