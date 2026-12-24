// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition_resource_config_instance_group.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_resource_config_instance_placement_config.dart';

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfig({
  /// Number of training instances.
  final pulumi.Input<int?>? instanceCount,

  /// Instance group definitions for the training job. See Instance Groups.
  final pulumi.Input<
    List<
      AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstanceGroup
    >?
  >?
  instanceGroups,

  /// Placement configuration for the training job. See Instance Placement Config.
  final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfig?
  >?
  instancePlacementConfig,

  /// Training instance type.
  final pulumi.Input<String?>? instanceType,

  /// Warm pool keep-alive period in seconds.
  final pulumi.Input<int?>? keepAlivePeriodInSeconds,

  /// ARN of the SageMaker AI training plan.
  final pulumi.Input<String?>? trainingPlanArn,

  /// KMS key ID used to encrypt the training volume.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// Size of the training volume in GiB.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstanceGroup
            >,
            List<Map<String, dynamic>>
          >(
            instanceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstanceGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instancePlacementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfig,
            Map<String, dynamic>
          >(instancePlacementConfig, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'keepAlivePeriodInSeconds': ?keepAlivePeriodInSeconds,
      'trainingPlanArn': ?trainingPlanArn,
      'volumeKmsKeyId': ?volumeKmsKeyId,
      'volumeSizeInGb': ?volumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceGroups: pulumi.decodeOptionalInput(
        map['instanceGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstanceGroup
              .fromMap,
        ),
      ),
      instancePlacementConfig: pulumi.decodeOptionalObjectInput(
        map['instancePlacementConfig'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfig
            .fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      keepAlivePeriodInSeconds: pulumi.decodeOptionalInput(
        map['keepAlivePeriodInSeconds'],
        pulumi.decodeInt,
      ),
      trainingPlanArn: pulumi.decodeOptionalInput(
        map['trainingPlanArn'],
        pulumi.decodeString,
      ),
      volumeKmsKeyId: pulumi.decodeOptionalInput(
        map['volumeKmsKeyId'],
        pulumi.decodeString,
      ),
      volumeSizeInGb: pulumi.decodeOptionalInput(
        map['volumeSizeInGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
