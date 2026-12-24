// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition.dart';
import 'algorithm_validation_specification_validation_profiles_transform_job_definition.dart';

class const AlgorithmValidationSpecificationValidationProfiles({
  /// Profile name.
  required final pulumi.Input<String> profileName,

  /// Training job definition used during validation. See Training Job Definition.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinition
  >
  trainingJobDefinition,

  /// Transform job definition used during validation. See Transform Job Definition.
  final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinition?
  >?
  transformJobDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileName': profileName,
      'trainingJobDefinition':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinition,
            Map<String, dynamic>
          >(trainingJobDefinition, (value) => value.toMap()),
      'transformJobDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinition,
            Map<String, dynamic>
          >(transformJobDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      trainingJobDefinition: pulumi.decodeObjectInput(
        map['trainingJobDefinition'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinition
            .fromMap,
      ),
      transformJobDefinition: pulumi.decodeOptionalObjectInput(
        map['transformJobDefinition'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinition
            .fromMap,
      ),
    );
  }
}
