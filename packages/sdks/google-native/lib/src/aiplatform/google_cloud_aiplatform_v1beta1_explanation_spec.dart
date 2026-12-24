// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_explanation_metadata.dart';
import 'google_cloud_aiplatform_v1beta1_explanation_parameters.dart';

/// Specification of Model explanation.
class const GoogleCloudAiplatformV1beta1ExplanationSpec({
  /// Optional. Metadata describing the Model's input and output for explanation.
  final pulumi.Input<GoogleCloudAiplatformV1beta1ExplanationMetadata?>?
  metadata,

  /// Parameters that configure explaining of the Model's predictions.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1ExplanationParameters>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ExplanationMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'parameters':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ExplanationParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        GoogleCloudAiplatformV1beta1ExplanationMetadata.fromMap,
      ),
      parameters: pulumi.decodeObjectInput(
        map['parameters'],
        GoogleCloudAiplatformV1beta1ExplanationParameters.fromMap,
      ),
    );
  }
}
