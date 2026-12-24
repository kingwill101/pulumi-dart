// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_inference_specification_container.dart';

class const AlgorithmInferenceSpecification({
  /// List of container definitions for inference.
  required final pulumi.Input<List<AlgorithmInferenceSpecificationContainer>>
  containers,

  /// Supported MIME types for inference requests.
  final pulumi.Input<List<String>?>? supportedContentTypes,

  /// Instance types supported for real-time inference.
  final pulumi.Input<List<String>?>? supportedRealtimeInferenceInstanceTypes,

  /// Supported MIME types for inference responses.
  final pulumi.Input<List<String>?>? supportedResponseMimeTypes,

  /// Instance types supported for batch transform.
  final pulumi.Input<List<String>?>? supportedTransformInstanceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<AlgorithmInferenceSpecificationContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  AlgorithmInferenceSpecificationContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'supportedContentTypes': ?supportedContentTypes,
      'supportedRealtimeInferenceInstanceTypes':
          ?supportedRealtimeInferenceInstanceTypes,
      'supportedResponseMimeTypes': ?supportedResponseMimeTypes,
      'supportedTransformInstanceTypes': ?supportedTransformInstanceTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          AlgorithmInferenceSpecificationContainer.fromMap,
        ),
      ),
      supportedContentTypes: pulumi.decodeOptionalInput(
        map['supportedContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedRealtimeInferenceInstanceTypes: pulumi.decodeOptionalInput(
        map['supportedRealtimeInferenceInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedResponseMimeTypes: pulumi.decodeOptionalInput(
        map['supportedResponseMimeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTransformInstanceTypes: pulumi.decodeOptionalInput(
        map['supportedTransformInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
