// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscription_message_transform_ai_inference_unstructured_inference.dart';

class const GetSubscriptionMessageTransformAiInference({
  /// The endpoint to a Vertex AI model of the form
  /// 'projects/{project}/locations/{location}/endpoints/{endpoint}' or
  /// 'projects/{project}/locations/{location}/publishers/{publisher}/models/{model}'.
  /// Vertex AI API requests will be sent to this endpoint.
  required final pulumi.Input<String> endpoint,

  /// The service account to use to make prediction requests against
  /// endpoints.
  required final pulumi.Input<String> serviceAccountEmail,

  /// Configuration for making inferences using arbitrary JSON payloads.
  required final pulumi.Input<
    List<GetSubscriptionMessageTransformAiInferenceUnstructuredInference>
  >
  unstructuredInferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'serviceAccountEmail': serviceAccountEmail,
      'unstructuredInferences':
          pulumi.Input.mapInputValue<
            List<
              GetSubscriptionMessageTransformAiInferenceUnstructuredInference
            >,
            List<Map<String, dynamic>>
          >(
            unstructuredInferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetSubscriptionMessageTransformAiInferenceUnstructuredInference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      unstructuredInferences: pulumi.decodeInput(
        map['unstructuredInferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionMessageTransformAiInferenceUnstructuredInference
              .fromMap,
        ),
      ),
    );
  }
}
