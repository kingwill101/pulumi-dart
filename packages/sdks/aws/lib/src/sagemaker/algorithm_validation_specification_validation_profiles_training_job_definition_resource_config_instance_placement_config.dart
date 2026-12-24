// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition_resource_config_instance_placement_config_placement_specification.dart';

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfig({
  /// Whether multiple jobs can share the placement configuration.
  final pulumi.Input<bool?>? enableMultipleJobs,

  /// Placement specifications for ultra servers. See Placement Specifications.
  final pulumi.Input<
    List<
      AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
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
              AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
            >,
            List<Map<String, dynamic>>
          >(
            placementSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification,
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
          AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionResourceConfigInstancePlacementConfigPlacementSpecification
              .fromMap,
        ),
      ),
    );
  }
}
