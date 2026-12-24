// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_explanation_metadata_response.dart';
import 'google_cloud_aiplatform_v1_explanation_parameters_response.dart';

/// Specification of Model explanation.
class const GoogleCloudAiplatformV1ExplanationSpecResponse({
  /// Optional. Metadata describing the Model's input and output for explanation.
  required final pulumi.Input<
    GoogleCloudAiplatformV1ExplanationMetadataResponse
  >
  metadata,

  /// Parameters that configure explaining of the Model's predictions.
  required final pulumi.Input<
    GoogleCloudAiplatformV1ExplanationParametersResponse
  >
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1ExplanationMetadataResponse,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'parameters':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1ExplanationParametersResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GoogleCloudAiplatformV1ExplanationMetadataResponse.fromMap,
      ),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        GoogleCloudAiplatformV1ExplanationParametersResponse.fromMap,
      ),
    );
  }
}
