// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessModelOpenaiModelConfig({
  /// JSON string containing provider-specific parameters to pass through to the OpenAI model provider unchanged.
  final pulumi.Input<String?>? additionalParams,

  /// API format for the model. Valid values are `responses` and `chatCompletions`.
  final pulumi.Input<String?>? apiFormat,

  /// ARN of the secret containing the API key.
  required final pulumi.Input<String> apiKeyArn,

  /// Maximum number of tokens to generate.
  final pulumi.Input<int?>? maxTokens,

  /// OpenAI model ID.
  required final pulumi.Input<String> modelId,

  /// Temperature for sampling.
  final pulumi.Input<double?>? temperature,

  /// Top-p sampling parameter.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalParams': ?additionalParams,
      'apiFormat': ?apiFormat,
      'apiKeyArn': apiKeyArn,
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
      apiKeyArn: pulumi.decodeInput(map['apiKeyArn'], pulumi.decodeString),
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
