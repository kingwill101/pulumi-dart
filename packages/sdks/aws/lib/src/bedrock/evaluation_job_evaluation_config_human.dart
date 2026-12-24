// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_human_custom_metric.dart';
import 'evaluation_job_evaluation_config_human_dataset_metric_config.dart';
import 'evaluation_job_evaluation_config_human_human_workflow_config.dart';

class const EvaluationJobEvaluationConfigHuman({
  /// One or more custom metrics for your human workers to use. See `evaluation_config.human.custom_metric` Block below.
  final pulumi.Input<List<EvaluationJobEvaluationConfigHumanCustomMetric>?>?
  customMetrics,

  /// One or more configurations for the prompt datasets and metrics to use. See `evaluation_config.human.dataset_metric_config` Block below.
  required final pulumi.Input<
    List<EvaluationJobEvaluationConfigHumanDatasetMetricConfig>
  >
  datasetMetricConfigs,

  /// Configuration for the human workflow. See `humanWorkflowConfig` Block below.
  final pulumi.Input<EvaluationJobEvaluationConfigHumanHumanWorkflowConfig?>?
  humanWorkflowConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<EvaluationJobEvaluationConfigHumanCustomMetric>,
            List<Map<String, dynamic>>
          >(
            customMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationJobEvaluationConfigHumanCustomMetric,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'datasetMetricConfigs':
          pulumi.Input.mapInputValue<
            List<EvaluationJobEvaluationConfigHumanDatasetMetricConfig>,
            List<Map<String, dynamic>>
          >(
            datasetMetricConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationJobEvaluationConfigHumanDatasetMetricConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'humanWorkflowConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfigHumanHumanWorkflowConfig,
            Map<String, dynamic>
          >(humanWorkflowConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetrics: pulumi.decodeOptionalInput(
        map['customMetrics'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationJobEvaluationConfigHumanCustomMetric.fromMap,
        ),
      ),
      datasetMetricConfigs: pulumi.decodeInput(
        map['datasetMetricConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationJobEvaluationConfigHumanDatasetMetricConfig.fromMap,
        ),
      ),
      humanWorkflowConfig: pulumi.decodeOptionalObjectInput(
        map['humanWorkflowConfig'],
        EvaluationJobEvaluationConfigHumanHumanWorkflowConfig.fromMap,
      ),
    );
  }
}
