// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_resource_config_instance_group.dart';
import 'hyper_parameter_tuning_job_training_job_definition_resource_config_instance_placement_config.dart';

class const HyperParameterTuningJobTrainingJobDefinitionResourceConfig({
  /// Number of instances.
  final pulumi.Input<int?>? instanceCount,

  /// Instance group settings. See `instanceGroups`.
  final pulumi.Input<
    List<
      HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstanceGroup
    >?
  >?
  instanceGroups,

  /// Placement settings. See `instancePlacementConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfig?
  >?
  instancePlacementConfig,

  /// Instance type.
  final pulumi.Input<String?>? instanceType,

  /// Warm pool keep-alive period in seconds.
  final pulumi.Input<int?>? keepAlivePeriodInSeconds,

  /// Training plan ARN.
  final pulumi.Input<String?>? trainingPlanArn,

  /// KMS key ID for volume encryption.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// Volume size in GB.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstanceGroup
            >,
            List<Map<String, dynamic>>
          >(
            instanceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstanceGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instancePlacementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfig,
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
          HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstanceGroup
              .fromMap,
        ),
      ),
      instancePlacementConfig: pulumi.decodeOptionalObjectInput(
        map['instancePlacementConfig'],
        HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfig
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
