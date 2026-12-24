// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_evaluator_evaluator_config_llm_as_ajudge_model_config.dart';
import 'agentcore_evaluator_evaluator_config_llm_as_ajudge_rating_scale.dart';

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudge({
  /// Instructions that tell the model how to score the agent.
  required final pulumi.Input<String> instructions,

  /// Which Bedrock model to use. See `modelConfig` below.
  required final pulumi.Input<
    AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfig
  >
  modelConfig,

  /// Scale used to score the agent. See `ratingScale` below.
  required final pulumi.Input<
    AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScale
  >
  ratingScale,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instructions': instructions,
      'modelConfig':
          pulumi.Input.mapInputValue<
            AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfig,
            Map<String, dynamic>
          >(modelConfig, (value) => value.toMap()),
      'ratingScale':
          pulumi.Input.mapInputValue<
            AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScale,
            Map<String, dynamic>
          >(ratingScale, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instructions: pulumi.decodeInput(
        map['instructions'],
        pulumi.decodeString,
      ),
      modelConfig: pulumi.decodeObjectInput(
        map['modelConfig'],
        AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeModelConfig.fromMap,
      ),
      ratingScale: pulumi.decodeObjectInput(
        map['ratingScale'],
        AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScale.fromMap,
      ),
    );
  }
}
