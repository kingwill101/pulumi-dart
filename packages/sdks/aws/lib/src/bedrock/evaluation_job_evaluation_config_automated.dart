// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config.dart';
import 'evaluation_job_evaluation_config_automated_dataset_metric_config.dart';
import 'evaluation_job_evaluation_config_automated_evaluator_model_config.dart';

class const EvaluationJobEvaluationConfigAutomated({
  /// Configuration for custom metrics to compute for the evaluation job. See `customMetricConfig` Block below.
  final pulumi.Input<EvaluationJobEvaluationConfigAutomatedCustomMetricConfig?>?
  customMetricConfig,

  /// One or more configurations for the prompt datasets and metrics to use. See `evaluation_config.automated.dataset_metric_config` Block below.
  required final pulumi.Input<
    List<EvaluationJobEvaluationConfigAutomatedDatasetMetricConfig>
  >
  datasetMetricConfigs,

  /// Configuration for the evaluator (judge) model. Required for automated jobs that use an LLM-as-judge metric, or that evaluate a knowledge base. See `evaluatorModelConfig` Block below.
  final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfig?
  >?
  evaluatorModelConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetricConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigAutomatedCustomMetricConfig,
            Map<String, dynamic>
          >(customMetricConfig, (value) => value.toMap()),
      'datasetMetricConfigs':
          pulumi.Input.mapInputValue<
            List<EvaluationJobEvaluationConfigAutomatedDatasetMetricConfig>,
            List<Map<String, dynamic>>
          >(
            datasetMetricConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationJobEvaluationConfigAutomatedDatasetMetricConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'evaluatorModelConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfig,
            Map<String, dynamic>
          >(evaluatorModelConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetricConfig: pulumi.decodeOptionalObjectInput(
        map['customMetricConfig'],
        EvaluationJobEvaluationConfigAutomatedCustomMetricConfig.fromMap,
      ),
      datasetMetricConfigs: pulumi.decodeInput(
        map['datasetMetricConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationJobEvaluationConfigAutomatedDatasetMetricConfig.fromMap,
        ),
      ),
      evaluatorModelConfig: pulumi.decodeOptionalObjectInput(
        map['evaluatorModelConfig'],
        EvaluationJobEvaluationConfigAutomatedEvaluatorModelConfig.fromMap,
      ),
    );
  }
}
