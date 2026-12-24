// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessModelLitellmModelConfig({
  /// JSON string containing provider-specific parameters to pass through to the LiteLLM model provider unchanged.
  final pulumi.Input<String?>? additionalParams,

  /// Base URL of the LiteLLM-compatible API endpoint.
  final pulumi.Input<String?>? apiBase,

  /// ARN of the secret containing the API key.
  final pulumi.Input<String?>? apiKeyArn,

  /// Maximum number of tokens to generate.
  final pulumi.Input<int?>? maxTokens,

  /// LiteLLM model ID.
  required final pulumi.Input<String> modelId,

  /// Temperature for sampling. Must be between 0 and 2.
  final pulumi.Input<double?>? temperature,

  /// Top-p sampling parameter. Must be between 0 and 1.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalParams': ?additionalParams,
      'apiBase': ?apiBase,
      'apiKeyArn': ?apiKeyArn,
      'maxTokens': ?maxTokens,
      'modelId': modelId,
      'temperature': ?temperature,
      'topP': ?topP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalParams: pulumi.decodeOptionalInput(
        map['additionalParams'],
        pulumi.decodeString,
      ),
      apiBase: pulumi.decodeOptionalInput(map['apiBase'], pulumi.decodeString),
      apiKeyArn: pulumi.decodeOptionalInput(
        map['apiKeyArn'],
        pulumi.decodeString,
      ),
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
    );
  }
}
