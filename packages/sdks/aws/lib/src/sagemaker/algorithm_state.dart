// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification.dart';
import 'algorithm_timeouts.dart';
import 'algorithm_training_specification.dart';
import 'algorithm_validation_specification.dart';

/// Input properties used for looking up and filtering Algorithm resources.
class const AlgorithmState({
  /// Description of the algorithm.
  final pulumi.Input<String?>? algorithmDescription,

  /// Name of the algorithm.
  final pulumi.Input<String?>? algorithmName,

  /// Status of the algorithm.
  final pulumi.Input<String?>? algorithmStatus,

  /// ARN of the algorithm.
  final pulumi.Input<String?>? arn,

  /// Whether to certify the algorithm for AWS Marketplace.
  final pulumi.Input<bool?>? certifyForMarketplace,

  /// Time when the algorithm was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime,

  /// Configuration for inference jobs that use this algorithm. See Inference Specification.
  final pulumi.Input<AlgorithmInferenceSpecification?>? inferenceSpecification,

  /// AWS Marketplace product ID associated with the algorithm.
  final pulumi.Input<String?>? productId,

  /// Region where this resource is managed. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including tags inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<AlgorithmTimeouts?>? timeouts,

  /// Configuration for training jobs that use this algorithm. See Training Specification.
  final pulumi.Input<AlgorithmTrainingSpecification?>? trainingSpecification,

  /// Configuration used to validate the algorithm. See Validation Specification.
  final pulumi.Input<AlgorithmValidationSpecification?>?
  validationSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'algorithmDescription': ?algorithmDescription,
      'algorithmName': ?algorithmName,
      'algorithmStatus': ?algorithmStatus,
      'arn': ?arn,
      'certifyForMarketplace': ?certifyForMarketplace,
      'creationTime': ?creationTime,
      'inferenceSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecification,
            Map<String, dynamic>
          >(inferenceSpecification, (value) => value.toMap()),
      'productId': ?productId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trainingSpecification':
          ?pulumi.Input.mapOptionalInputValue<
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
      algorithmName: pulumi.decodeOptionalInput(
        map['algorithmName'],
        pulumi.decodeString,
      ),
      algorithmStatus: pulumi.decodeOptionalInput(
        map['algorithmStatus'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      certifyForMarketplace: pulumi.decodeOptionalInput(
        map['certifyForMarketplace'],
        pulumi.decodeBool,
      ),
      creationTime: pulumi.decodeOptionalInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      inferenceSpecification: pulumi.decodeOptionalObjectInput(
        map['inferenceSpecification'],
        AlgorithmInferenceSpecification.fromMap,
      ),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        AlgorithmTimeouts.fromMap,
      ),
      trainingSpecification: pulumi.decodeOptionalObjectInput(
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
