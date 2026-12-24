// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config_custom_metric_custom_metric_definition_rating_scale.dart';

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinition({
  /// Prompt that instructs the evaluator model how to rate the model or RAG source under evaluation.
  required final pulumi.Input<String> instructions,

  /// Name for the custom metric. Must be unique in your AWS Region.
  required final pulumi.Input<String> name,

  /// One or more items defining the rating scale for the custom metric. See `ratingScale` Block below.
  final pulumi.Input<
    List<
      EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScale
    >?
  >?
  ratingScales,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instructions': instructions,
      'name': name,
      'ratingScales':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScale
            >,
            List<Map<String, dynamic>>
          >(
            ratingScales,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScale,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instructions: pulumi.decodeInput(
        map['instructions'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ratingScales: pulumi.decodeOptionalInput(
        map['ratingScales'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScale
              .fromMap,
        ),
      ),
    );
  }
}
