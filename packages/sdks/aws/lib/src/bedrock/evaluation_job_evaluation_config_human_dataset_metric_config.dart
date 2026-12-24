// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_human_dataset_metric_config_dataset.dart';

class const EvaluationJobEvaluationConfigHumanDatasetMetricConfig({
  /// Prompt dataset to use. See `dataset` Block below.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigHumanDatasetMetricConfigDataset
  >
  dataset,

  /// Names of the metrics to use for the evaluation job.
  required final pulumi.Input<List<String>> metricNames,

  /// Type of task to evaluate. Valid values: `Summarization`, `Classification`, `QuestionAndAnswer`, `Generation`, `Custom`.
  required final pulumi.Input<String> taskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigHumanDatasetMetricConfigDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'metricNames': metricNames,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        EvaluationJobEvaluationConfigHumanDatasetMetricConfigDataset.fromMap,
      ),
      metricNames: pulumi.decodeInput(
        map['metricNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}
