// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config_custom_metric_custom_metric_definition_rating_scale_value.dart';

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScale({
  /// Definition for one rating in the custom metric rating scale.
  required final pulumi.Input<String> definition,

  /// Value for one rating in the custom metric rating scale. See `value` Block below.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScaleValue
  >
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definition': definition,
      'value':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScaleValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definition: pulumi.decodeInput(map['definition'], pulumi.decodeString),
      value: pulumi.decodeObjectInput(
        map['value'],
        EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinitionRatingScaleValue
            .fromMap,
      ),
    );
  }
}
