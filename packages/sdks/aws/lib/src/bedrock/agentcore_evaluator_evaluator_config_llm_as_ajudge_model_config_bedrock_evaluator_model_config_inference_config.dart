// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfigBedrockEvaluatorModelConfigInferenceConfig({
  /// Maximum number of tokens to generate in the model response. Must be at least 1.
  final pulumi.Input<int?>? maxTokens,

  /// List of sequences that cause the model to stop generating tokens.
  final pulumi.Input<List<String>?>? stopSequences,

  /// Temperature value that controls randomness. Range 0–1.
  final pulumi.Input<double?>? temperature,

  /// Top-p sampling parameter. Range 0–1.
  final pulumi.Input<double?>? topP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxTokens': ?maxTokens,
      'stopSequences': ?stopSequences,
      'temperature': ?temperature,
      'topP': ?topP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxTokens: pulumi.decodeOptionalInput(map['maxTokens'], pulumi.decodeInt),
      stopSequences: pulumi.decodeOptionalInput(
        map['stopSequences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      temperature: pulumi.decodeOptionalInput(
        map['temperature'],
        pulumi.decodeNumber,
      ),
      topP: pulumi.decodeOptionalInput(map['topP'], pulumi.decodeNumber),
    );
  }
}
