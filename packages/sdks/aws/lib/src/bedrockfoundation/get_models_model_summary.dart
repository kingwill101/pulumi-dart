// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetModelsModelSummary({
  /// Customizations that the model supports.
  required final pulumi.Input<List<String>> customizationsSupporteds,

  /// Inference types that the model supports.
  required final pulumi.Input<List<String>> inferenceTypesSupporteds,

  /// Input modalities that the model supports.
  required final pulumi.Input<List<String>> inputModalities,

  /// Model ARN.
  required final pulumi.Input<String> modelArn,

  /// Model identifier.
  required final pulumi.Input<String> modelId,

  /// Model name.
  required final pulumi.Input<String> modelName,

  /// Output modalities that the model supports.
  required final pulumi.Input<List<String>> outputModalities,

  /// Model provider name.
  required final pulumi.Input<String> providerName,

  /// Whether the model supports streaming.
  required final pulumi.Input<bool> responseStreamingSupported,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizationsSupporteds': customizationsSupporteds,
      'inferenceTypesSupporteds': inferenceTypesSupporteds,
      'inputModalities': inputModalities,
      'modelArn': modelArn,
      'modelId': modelId,
      'modelName': modelName,
      'outputModalities': outputModalities,
      'providerName': providerName,
      'responseStreamingSupported': responseStreamingSupported,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizationsSupporteds: pulumi.decodeInput(
        map['customizationsSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inferenceTypesSupporteds: pulumi.decodeInput(
        map['inferenceTypesSupporteds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputModalities: pulumi.decodeInput(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelArn: pulumi.decodeInput(map['modelArn'], pulumi.decodeString),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      outputModalities: pulumi.decodeInput(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerName: pulumi.decodeInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      responseStreamingSupported: pulumi.decodeInput(
        map['responseStreamingSupported'],
        pulumi.decodeBool,
      ),
    );
  }
}
