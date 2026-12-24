// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config_custom_metric.dart';
import 'evaluation_job_evaluation_config_automated_custom_metric_config_evaluator_model_config.dart';

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfig({
  /// One or more custom metric definitions. See `evaluation_config.automated.custom_metric_config.custom_metric` Block below.
  required final pulumi.Input<
    List<EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetric>
  >
  customMetrics,

  /// Configuration for the evaluator model used to compute the custom metrics. See `evaluatorModelConfig` Block above.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfig
  >
  evaluatorModelConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetrics':
          pulumi.Input.mapInputValue<
            List<
              EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetric
            >,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evaluatorModelConfig':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfig,
            Map<String, dynamic>
          >(evaluatorModelConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetrics: pulumi.decodeInput(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetric
              .fromMap,
        ),
      ),
      evaluatorModelConfig: pulumi.decodeObjectInput(
        map['evaluatorModelConfig'],
        EvaluationJobEvaluationConfigAutomatedCustomMetricConfigEvaluatorModelConfig
            .fromMap,
      ),
    );
  }
}
