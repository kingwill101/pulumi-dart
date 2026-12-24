// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_transform_job_definition_transform_input.dart';
import 'algorithm_validation_specification_validation_profiles_transform_job_definition_transform_output.dart';
import 'algorithm_validation_specification_validation_profiles_transform_job_definition_transform_resources.dart';

class const AlgorithmValidationSpecificationValidationProfilesTransformJobDefinition({
  /// Batch strategy for the transform job. Allowed values are: `MultiRecord` and `SingleRecord`.
  final pulumi.Input<String?>? batchStrategy,

  /// Environment variables to pass to the transform container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Maximum number of parallel transform requests.
  final pulumi.Input<int?>? maxConcurrentTransforms,

  /// Maximum payload size, in MiB, for transform requests.
  final pulumi.Input<int?>? maxPayloadInMb,

  /// Input configuration for the transform job. See Transform Input.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInput
  >
  transformInput,

  /// Output configuration for the transform job. See Transform Output.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformOutput
  >
  transformOutput,

  /// Compute resources for the transform job. See Transform Resources.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformResources
  >
  transformResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchStrategy': ?batchStrategy,
      'environment': ?environment,
      'maxConcurrentTransforms': ?maxConcurrentTransforms,
      'maxPayloadInMb': ?maxPayloadInMb,
      'transformInput':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInput,
            Map<String, dynamic>
          >(transformInput, (value) => value.toMap()),
      'transformOutput':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformOutput,
            Map<String, dynamic>
          >(transformOutput, (value) => value.toMap()),
      'transformResources':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformResources,
            Map<String, dynamic>
          >(transformResources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchStrategy: pulumi.decodeOptionalInput(
        map['batchStrategy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxConcurrentTransforms: pulumi.decodeOptionalInput(
        map['maxConcurrentTransforms'],
        pulumi.decodeInt,
      ),
      maxPayloadInMb: pulumi.decodeOptionalInput(
        map['maxPayloadInMb'],
        pulumi.decodeInt,
      ),
      transformInput: pulumi.decodeObjectInput(
        map['transformInput'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformInput
            .fromMap,
      ),
      transformOutput: pulumi.decodeObjectInput(
        map['transformOutput'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformOutput
            .fromMap,
      ),
      transformResources: pulumi.decodeObjectInput(
        map['transformResources'],
        AlgorithmValidationSpecificationValidationProfilesTransformJobDefinitionTransformResources
            .fromMap,
      ),
    );
  }
}
