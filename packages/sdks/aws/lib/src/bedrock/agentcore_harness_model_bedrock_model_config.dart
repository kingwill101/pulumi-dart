// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessModelBedrockModelConfig({
  /// JSON string containing provider-specific parameters to pass through to the Bedrock model provider unchanged.
  final pulumi.Input<String?>? additionalParams,

  /// API format for the model. Valid values are `converseStream`, `responses`, and `chatCompletions`.
  final pulumi.Input<String?>? apiFormat,

  /// Maximum number of tokens to generate.
  final pulumi.Input<int?>? maxTokens,

  /// Bedrock model ID (e.g., `anthropic.claude-sonnet-4-20250514`).
  required final pulumi.Input<String> modelId,

  /// Temperature for sampling. Must be between 0 and 2.
  final pulumi.Input<double?>? temperature,

  /// Top-p (nucleus) sampling parameter. Must be between 0 and 1.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalParams': ?additionalParams,
      'apiFormat': ?apiFormat,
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
      apiFormat: pulumi.decodeOptionalInput(
        map['apiFormat'],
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
