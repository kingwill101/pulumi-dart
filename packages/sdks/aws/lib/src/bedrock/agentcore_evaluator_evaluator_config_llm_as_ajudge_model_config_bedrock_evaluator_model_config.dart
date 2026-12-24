// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_evaluator_evaluator_config_llm_as_ajudge_model_config_bedrock_evaluator_model_config_inference_config.dart';

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfigBedrockEvaluatorModelConfig({
  /// JSON-encoded model-specific request fields, for settings not covered by `inferenceConfig`.
  final pulumi.Input<String?>? additionalModelRequestFields,

  /// Settings that control how the model generates its response. See `inferenceConfig` below.
  final pulumi.Input<
    AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfigBedrockEvaluatorModelConfigInferenceConfig?
  >?
  inferenceConfig,

  /// Identifier of the Amazon Bedrock model to use for evaluation.
  required final pulumi.Input<String> modelId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalModelRequestFields': ?additionalModelRequestFields,
      'inferenceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfigBedrockEvaluatorModelConfigInferenceConfig,
            Map<String, dynamic>
          >(inferenceConfig, (value) => value.toMap()),
      'modelId': modelId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalModelRequestFields: pulumi.decodeOptionalInput(
        map['additionalModelRequestFields'],
        pulumi.decodeString,
      ),
      inferenceConfig: pulumi.decodeOptionalObjectInput(
        map['inferenceConfig'],
        AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfigBedrockEvaluatorModelConfigInferenceConfig
            .fromMap,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
    );
  }
}
