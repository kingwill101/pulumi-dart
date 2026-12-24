// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_resource_config_instance_group.dart';
import 'training_job_resource_config_instance_placement_config.dart';

class const TrainingJobResourceConfig({
  /// Number of ML compute instances to use. Conflicts with `instanceGroups`.
  final pulumi.Input<int?>? instanceCount,

  /// List of instance groups for heterogeneous cluster training. Maximum of 5. Conflicts with `instanceCount`, `instanceType`, and `keepAlivePeriodInSeconds`. See `instanceGroups` below.
  final pulumi.Input<List<TrainingJobResourceConfigInstanceGroup>?>?
  instanceGroups,

  /// Instance placement configuration. See `instancePlacementConfig` below.
  final pulumi.Input<TrainingJobResourceConfigInstancePlacementConfig?>?
  instancePlacementConfig,

  /// ML compute instance type. Conflicts with `instanceGroups`.
  final pulumi.Input<String?>? instanceType,

  /// Time in seconds to keep instances alive after training completes, for warm pool reuse. Valid values: 0–3600. Conflicts with `instanceGroups`.
  final pulumi.Input<int?>? keepAlivePeriodInSeconds,

  /// ARN of the training plan to use.
  final pulumi.Input<String?>? trainingPlanArn,

  /// KMS key ID used to encrypt data on the storage volume.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// Size of the storage volume attached to each instance, in GB.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceCount': ?instanceCount,
      'instanceGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrainingJobResourceConfigInstanceGroup>,
            List<Map<String, dynamic>>
          >(
            instanceGroups,
            (value) =>
                pulumi.Input.encodeList<
                  TrainingJobResourceConfigInstanceGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instancePlacementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobResourceConfigInstancePlacementConfig,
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
          TrainingJobResourceConfigInstanceGroup.fromMap,
        ),
      ),
      instancePlacementConfig: pulumi.decodeOptionalObjectInput(
        map['instancePlacementConfig'],
        TrainingJobResourceConfigInstancePlacementConfig.fromMap,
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
