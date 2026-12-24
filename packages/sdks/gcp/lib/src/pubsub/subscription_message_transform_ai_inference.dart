// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_message_transform_ai_inference_unstructured_inference.dart';

class const SubscriptionMessageTransformAiInference({
  /// The endpoint to a Vertex AI model of the form
  /// `projects/{project}/locations/{location}/endpoints/{endpoint}` or
  /// `projects/{project}/locations/{location}/publishers/{publisher}/models/{model}`.
  /// Vertex AI API requests will be sent to this endpoint.
  required final pulumi.Input<String> endpoint,

  /// The service account to use to make prediction requests against
  /// endpoints.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// Configuration for making inferences using arbitrary JSON payloads.
  /// Structure is documented below.
  final pulumi.Input<
    SubscriptionMessageTransformAiInferenceUnstructuredInference?
  >?
  unstructuredInference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'serviceAccountEmail': ?serviceAccountEmail,
      'unstructuredInference':
          ?pulumi.Input.mapOptionalInputValue<
            SubscriptionMessageTransformAiInferenceUnstructuredInference,
            Map<String, dynamic>
          >(unstructuredInference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      unstructuredInference: pulumi.decodeOptionalObjectInput(
        map['unstructuredInference'],
        SubscriptionMessageTransformAiInferenceUnstructuredInference.fromMap,
      ),
    );
  }
}
