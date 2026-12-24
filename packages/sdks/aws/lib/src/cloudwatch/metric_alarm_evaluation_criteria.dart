// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_alarm_evaluation_criteria_promql_criteria.dart';

class const MetricAlarmEvaluationCriteria({
  /// The PromQL criteria for the alarm evaluation.
  required final pulumi.Input<MetricAlarmEvaluationCriteriaPromqlCriteria>
  promqlCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'promqlCriteria':
          pulumi.Input.mapInputValue<
            MetricAlarmEvaluationCriteriaPromqlCriteria,
            Map<String, dynamic>
          >(promqlCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      promqlCriteria: pulumi.decodeObjectInput(
        map['promqlCriteria'],
        MetricAlarmEvaluationCriteriaPromqlCriteria.fromMap,
      ),
    );
  }
}
