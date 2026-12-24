// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_explanation_metadata_response.dart';
import 'google_cloud_aiplatform_v1beta1_explanation_parameters_response.dart';

/// Specification of Model explanation.
class const GoogleCloudAiplatformV1beta1ExplanationSpecResponse({
  /// Optional. Metadata describing the Model's input and output for explanation.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ExplanationMetadataResponse
  >
  metadata,

  /// Parameters that configure explaining of the Model's predictions.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ExplanationParametersResponse
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExplanationMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'parameters':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExplanationParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GoogleCloudAiplatformV1beta1ExplanationMetadataResponse.fromMap,
      ),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        GoogleCloudAiplatformV1beta1ExplanationParametersResponse.fromMap,
      ),
    );
  }
}
