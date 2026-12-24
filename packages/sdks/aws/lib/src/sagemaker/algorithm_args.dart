// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification.dart';
import 'algorithm_timeouts.dart';
import 'algorithm_training_specification.dart';
import 'algorithm_validation_specification.dart';

/// {@template pulumi_sagemaker_algorithm_algorithm_args_doc}
/// The set of arguments for Algorithm.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_algorithm_algorithm_args_doc}
class const AlgorithmArgs({
  /// Description of the algorithm.
  final pulumi.Input<String?>? algorithmDescription,

  /// Name of the algorithm.
  required final pulumi.Input<String> algorithmName,

  /// Whether to certify the algorithm for AWS Marketplace.
  final pulumi.Input<bool?>? certifyForMarketplace,

  /// Configuration for inference jobs that use this algorithm. See Inference Specification.
  final pulumi.Input<AlgorithmInferenceSpecification?>? inferenceSpecification,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<AlgorithmTimeouts?>? timeouts,

  /// Configuration for training jobs that use this algorithm. See Training Specification.
  required final pulumi.Input<AlgorithmTrainingSpecification>
  trainingSpecification,

  /// Configuration used to validate the algorithm. See Validation Specification.
  final pulumi.Input<AlgorithmValidationSpecification?>?
  validationSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithmDescription': ?algorithmDescription,
      'algorithmName': algorithmName,
      'certifyForMarketplace': ?certifyForMarketplace,
      'inferenceSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecification,
            Map<String, dynamic>
          >(inferenceSpecification, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trainingSpecification':
          pulumi.Input.mapInputValue<
            AlgorithmTrainingSpecification,
            Map<String, dynamic>
          >(trainingSpecification, (value) => value.toMap()),
      'validationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecification,
            Map<String, dynamic>
          >(validationSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      algorithmDescription: pulumi.decodeOptionalInput(
        map['algorithmDescription'],
        pulumi.decodeString,
      ),
      algorithmName: pulumi.decodeInput(
        map['algorithmName'],
        pulumi.decodeString,
      ),
      certifyForMarketplace: pulumi.decodeOptionalInput(
        map['certifyForMarketplace'],
        pulumi.decodeBool,
      ),
      inferenceSpecification: pulumi.decodeOptionalObjectInput(
        map['inferenceSpecification'],
        AlgorithmInferenceSpecification.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AlgorithmTimeouts.fromMap,
      ),
      trainingSpecification: pulumi.decodeObjectInput(
        map['trainingSpecification'],
        AlgorithmTrainingSpecification.fromMap,
      ),
      validationSpecification: pulumi.decodeOptionalObjectInput(
        map['validationSpecification'],
        AlgorithmValidationSpecification.fromMap,
      ),
    );
  }
}
