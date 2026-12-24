// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_component_specification_container_container_metrics_config.dart';

class const InferenceComponentSpecificationContainer({
  /// Amazon S3 path where the model artifacts are stored (.tar.gz).
  final pulumi.Input<String?>? artifactUrl,

  /// Configuration for container metrics scraping. See `containerMetricsConfig` Block.
  final pulumi.Input<
    InferenceComponentSpecificationContainerContainerMetricsConfig?
  >?
  containerMetricsConfig,

  /// Environment variables to set in the Docker container.
  final pulumi.Input<Map<String, String>?>? environment,

  /// Amazon ECR path where the Docker image for the model is stored.
  final pulumi.Input<String?>? image,

  /// Specific digest path of the container image that was resolved and deployed.
  final pulumi.Input<String?>? resolvedImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactUrl': ?artifactUrl,
      'containerMetricsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceComponentSpecificationContainerContainerMetricsConfig,
            Map<String, dynamic>
          >(containerMetricsConfig, (value) => value.toMap()),
      'environment': ?environment,
      'image': ?image,
      'resolvedImage': ?resolvedImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactUrl: pulumi.decodeOptionalInput(
        map['artifactUrl'],
        pulumi.decodeString,
      ),
      containerMetricsConfig: pulumi.decodeOptionalObjectInput(
        map['containerMetricsConfig'],
        InferenceComponentSpecificationContainerContainerMetricsConfig.fromMap,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      resolvedImage: pulumi.decodeOptionalInput(
        map['resolvedImage'],
        pulumi.decodeString,
      ),
    );
  }
}
