// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'model_primary_container_additional_model_data_source.dart';
import 'model_primary_container_image_config.dart';
import 'model_primary_container_model_data_source.dart';
import 'model_primary_container_multi_model_config.dart';

class const ModelPrimaryContainer({
  /// Additional data sources that are available to the model in addition to those specified in `modelDataSource`. See Additional Model Data Source.
  final pulumi.Input<List<ModelPrimaryContainerAdditionalModelDataSource>?>?
  additionalModelDataSources,

  /// DNS host name for the container.
  final pulumi.Input<String?>? containerHostname,

  /// Environment variables for the Docker container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Registry path where the inference code image is stored in Amazon ECR.
  final pulumi.Input<String?>? image,

  /// Whether the model container is in Amazon ECR or a private Docker registry accessible from your VPC. For more information see [Using a Private Docker Registry for Real-Time Inference Containers](https://docs.aws.amazon.com/sagemaker/latest/dg/your-algorithms-containers-inference-private.html). see Image Config.
  final pulumi.Input<ModelPrimaryContainerImageConfig?>? imageConfig,

  /// Inference specification name in the model package version.
  final pulumi.Input<String?>? inferenceSpecificationName,
  final pulumi.Input<String?>? mode,

  /// Location of model data to deploy. Use this for uncompressed model deployment. For information about how to deploy an uncompressed model, see [Deploying uncompressed models](https://docs.aws.amazon.com/sagemaker/latest/dg/large-model-inference-uncompressed.html) in the _AWS SageMaker AI Developer Guide_.
  final pulumi.Input<ModelPrimaryContainerModelDataSource?>? modelDataSource,

  /// URL for the S3 location where model artifacts are stored.
  final pulumi.Input<String?>? modelDataUrl,

  /// ARN of the model package to use to create the model.
  /// A list of key value pairs.
  final pulumi.Input<String?>? modelPackageName,

  /// Specifies additional configuration for multi-model endpoints. see Multi Model Config.
  final pulumi.Input<ModelPrimaryContainerMultiModelConfig?>? multiModelConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalModelDataSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ModelPrimaryContainerAdditionalModelDataSource>,
            List<Map<String, dynamic>>
          >(
            additionalModelDataSources,
            (value) =>
                pulumi.Input.encodeList<
                  ModelPrimaryContainerAdditionalModelDataSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'containerHostname': ?containerHostname,
      'environment': ?environment,
      'image': ?image,
      'imageConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerImageConfig,
            Map<String, dynamic>
          >(imageConfig, (value) => value.toMap()),
      'inferenceSpecificationName': ?inferenceSpecificationName,
      'mode': ?mode,
      'modelDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerModelDataSource,
            Map<String, dynamic>
          >(modelDataSource, (value) => value.toMap()),
      'modelDataUrl': ?modelDataUrl,
      'modelPackageName': ?modelPackageName,
      'multiModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPrimaryContainerMultiModelConfig,
            Map<String, dynamic>
          >(multiModelConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalModelDataSources: pulumi.decodeOptionalInput(
        map['additionalModelDataSources'],
        (value) => pulumi.decodeObjectList(
          value,
          ModelPrimaryContainerAdditionalModelDataSource.fromMap,
        ),
      ),
      containerHostname: pulumi.decodeOptionalInput(
        map['containerHostname'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageConfig: pulumi.decodeOptionalObjectInput(
        map['imageConfig'],
        ModelPrimaryContainerImageConfig.fromMap,
      ),
      inferenceSpecificationName: pulumi.decodeOptionalInput(
        map['inferenceSpecificationName'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      modelDataSource: pulumi.decodeOptionalObjectInput(
        map['modelDataSource'],
        ModelPrimaryContainerModelDataSource.fromMap,
      ),
      modelDataUrl: pulumi.decodeOptionalInput(
        map['modelDataUrl'],
        pulumi.decodeString,
      ),
      modelPackageName: pulumi.decodeOptionalInput(
        map['modelPackageName'],
        pulumi.decodeString,
      ),
      multiModelConfig: pulumi.decodeOptionalObjectInput(
        map['multiModelConfig'],
        ModelPrimaryContainerMultiModelConfig.fromMap,
      ),
    );
  }
}
