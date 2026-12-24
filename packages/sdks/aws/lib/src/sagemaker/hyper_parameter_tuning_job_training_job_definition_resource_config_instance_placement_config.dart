// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_resource_config_instance_placement_config_placement_specification.dart';

class const HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfig({
  /// Whether to run multiple jobs on shared infrastructure.
  final pulumi.Input<bool?>? enableMultipleJobs,

  /// Placement details. See `placementSpecifications`.
  final pulumi.Input<
    List<
      HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
    >?
  >?
  placementSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableMultipleJobs': ?enableMultipleJobs,
      'placementSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
            >,
            List<Map<String, dynamic>>
          >(
            placementSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableMultipleJobs: pulumi.decodeOptionalInput(
        map['enableMultipleJobs'],
        pulumi.decodeBool,
      ),
      placementSpecifications: pulumi.decodeOptionalInput(
        map['placementSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
              .fromMap,
        ),
      ),
    );
  }
}
