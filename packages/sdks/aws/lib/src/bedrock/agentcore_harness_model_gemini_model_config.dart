// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessModelGeminiModelConfig({
  /// JSON string containing provider-specific parameters to pass through to the Gemini model provider unchanged.
  final pulumi.Input<String?>? additionalParams,

  /// ARN of the secret containing the API key.
  required final pulumi.Input<String> apiKeyArn,

  /// Maximum number of tokens to generate.
  final pulumi.Input<int?>? maxTokens,

  /// Gemini model ID.
  required final pulumi.Input<String> modelId,

  /// Temperature for sampling.
  final pulumi.Input<double?>? temperature,

  /// Top-k sampling parameter.
  final pulumi.Input<int?>? topK,

  /// Top-p sampling parameter.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalParams': ?additionalParams,
      'apiKeyArn': apiKeyArn,
      'maxTokens': ?maxTokens,
      'modelId': modelId,
      'temperature': ?temperature,
      'topK': ?topK,
      'topP': ?topP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalParams: pulumi.decodeOptionalInput(
        map['additionalParams'],
        pulumi.decodeString,
      ),
      apiKeyArn: pulumi.decodeInput(map['apiKeyArn'], pulumi.decodeString),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      topK: pulumi.decodeOptionalInput(map['topK'], pulumi.decodeInt),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
    );
  }
}
