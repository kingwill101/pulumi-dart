// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification_container_additional_s3_data_source.dart';
import 'algorithm_inference_specification_container_base_model.dart';
import 'algorithm_inference_specification_container_model_data_source.dart';
import 'algorithm_inference_specification_container_model_input.dart';

class const AlgorithmInferenceSpecificationContainer({
  /// Additional model data to make available to the container. See Additional S3 Data Source.
  final pulumi.Input<
    AlgorithmInferenceSpecificationContainerAdditionalS3DataSource?
  >?
  additionalS3DataSource,

  /// Base model information for the container. See Base Model.
  final pulumi.Input<AlgorithmInferenceSpecificationContainerBaseModel?>?
  baseModel,

  /// DNS host name for the container.
  final pulumi.Input<String?>? containerHostname,

  /// Environment variables to pass to the container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Machine learning framework in the container image.
  final pulumi.Input<String?>? framework,

  /// Framework version in the container image.
  final pulumi.Input<String?>? frameworkVersion,

  /// Container image URI.
  final pulumi.Input<String?>? image,

  /// Digest of the container image.
  final pulumi.Input<String?>? imageDigest,

  /// Whether the container is used as a checkpoint container.
  final pulumi.Input<bool?>? isCheckpoint,

  /// ETag for `modelDataUrl`.
  final pulumi.Input<String?>? modelDataEtag,

  /// Source of model data for the container. See Model Data Source.
  final pulumi.Input<AlgorithmInferenceSpecificationContainerModelDataSource?>?
  modelDataSource,

  /// S3 or HTTPS URL of the model artifacts.
  final pulumi.Input<String?>? modelDataUrl,

  /// Additional model input configuration. See Model Input.
  final pulumi.Input<AlgorithmInferenceSpecificationContainerModelInput?>?
  modelInput,

  /// Name of a pre-existing model nearest to the one being created.
  final pulumi.Input<String?>? nearestModelName,

  /// AWS Marketplace product ID.
  final pulumi.Input<String?>? productId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalS3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerAdditionalS3DataSource,
            Map<String, dynamic>
          >(additionalS3DataSource, (value) => value.toMap()),
      'baseModel':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerBaseModel,
            Map<String, dynamic>
          >(baseModel, (value) => value.toMap()),
      'containerHostname': ?containerHostname,
      'environment': ?environment,
      'framework': ?framework,
      'frameworkVersion': ?frameworkVersion,
      'image': ?image,
      'imageDigest': ?imageDigest,
      'isCheckpoint': ?isCheckpoint,
      'modelDataEtag': ?modelDataEtag,
      'modelDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerModelDataSource,
            Map<String, dynamic>
          >(modelDataSource, (value) => value.toMap()),
      'modelDataUrl': ?modelDataUrl,
      'modelInput':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmInferenceSpecificationContainerModelInput,
            Map<String, dynamic>
          >(modelInput, (value) => value.toMap()),
      'nearestModelName': ?nearestModelName,
      'productId': ?productId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalS3DataSource: pulumi.decodeOptionalObjectInput(
        map['additionalS3DataSource'],
        AlgorithmInferenceSpecificationContainerAdditionalS3DataSource.fromMap,
      ),
      baseModel: pulumi.decodeOptionalObjectInput(
        map['baseModel'],
        AlgorithmInferenceSpecificationContainerBaseModel.fromMap,
      ),
      containerHostname: pulumi.decodeOptionalInput(
        map['containerHostname'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      frameworkVersion: pulumi.decodeOptionalInput(
        map['frameworkVersion'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageDigest: pulumi.decodeOptionalInput(
        map['imageDigest'],
        pulumi.decodeString,
      ),
      isCheckpoint: pulumi.decodeOptionalInput(
        map['isCheckpoint'],
        pulumi.decodeBool,
      ),
      modelDataEtag: pulumi.decodeOptionalInput(
        map['modelDataEtag'],
        pulumi.decodeString,
      ),
      modelDataSource: pulumi.decodeOptionalObjectInput(
        map['modelDataSource'],
        AlgorithmInferenceSpecificationContainerModelDataSource.fromMap,
      ),
      modelDataUrl: pulumi.decodeOptionalInput(
        map['modelDataUrl'],
        pulumi.decodeString,
      ),
      modelInput: pulumi.decodeOptionalObjectInput(
        map['modelInput'],
        AlgorithmInferenceSpecificationContainerModelInput.fromMap,
      ),
      nearestModelName: pulumi.decodeOptionalInput(
        map['nearestModelName'],
        pulumi.decodeString,
      ),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
    );
  }
}
