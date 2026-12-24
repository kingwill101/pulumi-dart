// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_hyper_parameter_tuning_resource_config_instance_config.dart';

class const HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfig({
  /// Allocation strategy for tuning resources.
  final pulumi.Input<String?>? allocationStrategy,

  /// Per-instance-type resource settings. See `instanceConfigs`.
  final pulumi.Input<
    List<
      HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfigInstanceConfig
    >?
  >?
  instanceConfigs,

  /// Number of training instances.
  final pulumi.Input<int?>? instanceCount,

  /// Training instance type.
  final pulumi.Input<String?>? instanceType,

  /// KMS key ID for volume encryption.
  final pulumi.Input<String?>? volumeKmsKeyId,

  /// Volume size in GB.
  ///
  /// Do not set `instanceCount`, `instanceType`, or `volumeSizeInGb` when `instanceConfigs` is set.
  final pulumi.Input<int?>? volumeSizeInGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'instanceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfigInstanceConfig
            >,
            List<Map<String, dynamic>>
          >(
            instanceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfigInstanceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceCount': ?instanceCount,
      'instanceType': ?instanceType,
      'volumeKmsKeyId': ?volumeKmsKeyId,
      'volumeSizeInGb': ?volumeSizeInGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      instanceConfigs: pulumi.decodeOptionalInput(
        map['instanceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinitionHyperParameterTuningResourceConfigInstanceConfig
              .fromMap,
        ),
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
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
