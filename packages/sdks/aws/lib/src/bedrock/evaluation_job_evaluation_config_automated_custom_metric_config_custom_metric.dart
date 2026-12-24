// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config_automated_custom_metric_config_custom_metric_custom_metric_definition.dart';

class const EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetric({
  /// Definition of the custom metric. See `customMetricDefinition` Block below.
  required final pulumi.Input<
    EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinition
  >
  customMetricDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customMetricDefinition':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinition,
            Map<String, dynamic>
          >(customMetricDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customMetricDefinition: pulumi.decodeObjectInput(
        map['customMetricDefinition'],
        EvaluationJobEvaluationConfigAutomatedCustomMetricConfigCustomMetricCustomMetricDefinition
            .fromMap,
      ),
    );
  }
}
