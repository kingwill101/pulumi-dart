// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_evaluator_evaluator_config_llm_as_ajudge_rating_scale_categorical.dart';
import 'agentcore_evaluator_evaluator_config_llm_as_ajudge_rating_scale_numerical.dart';

class const AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScale({
  /// One or more categorical rating scale definitions. See `categorical` below.
  final pulumi.Input<
    List<AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleCategorical>?
  >?
  categoricals,

  /// One or more numerical rating scale definitions. See `numerical` below.
  final pulumi.Input<
    List<AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleNumerical>?
  >?
  numericals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categoricals':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleCategorical
            >,
            List<Map<String, dynamic>>
          >(
            categoricals,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleCategorical,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numericals':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleNumerical
            >,
            List<Map<String, dynamic>>
          >(
            numericals,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleNumerical,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categoricals: pulumi.decodeOptionalInput(
        map['categoricals'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleCategorical
              .fromMap,
        ),
      ),
      numericals: pulumi.decodeOptionalInput(
        map['numericals'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreEvaluatorEvaluatorConfigLlmAsAJudgeRatingScaleNumerical
              .fromMap,
        ),
      ),
    );
  }
}
