// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_telemetry_rule_condition.dart';
import 'alert_rule_telemetry_rule_evaluation.dart';
import 'alert_rule_telemetry_rule_no_data.dart';
import 'alert_rule_telemetry_rule_query.dart';

class const AlertRuleTelemetryRule({
  /// Condition that determines when the alert fires. See below.
  required final pulumi.Input<AlertRuleTelemetryRuleCondition> condition,

  /// Evaluation cadence and durations. See below.
  required final pulumi.Input<AlertRuleTelemetryRuleEvaluation> evaluation,

  /// How the alert behaves when the query returns no data. See below.
  required final pulumi.Input<AlertRuleTelemetryRuleNoData> noData,

  /// Query to evaluate. See below.
  required final pulumi.Input<AlertRuleTelemetryRuleQuery> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition':
          pulumi.Input.mapInputValue<
            AlertRuleTelemetryRuleCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'evaluation':
          pulumi.Input.mapInputValue<
            AlertRuleTelemetryRuleEvaluation,
            Map<String, dynamic>
          >(evaluation, (value) => value.toMap()),
      'noData':
          pulumi.Input.mapInputValue<
            AlertRuleTelemetryRuleNoData,
            Map<String, dynamic>
          >(noData, (value) => value.toMap()),
      'query':
          pulumi.Input.mapInputValue<
            AlertRuleTelemetryRuleQuery,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeObjectInput(
        map['condition'],
        AlertRuleTelemetryRuleCondition.fromMap,
      ),
      evaluation: pulumi.decodeObjectInput(
        map['evaluation'],
        AlertRuleTelemetryRuleEvaluation.fromMap,
      ),
      noData: pulumi.decodeObjectInput(
        map['noData'],
        AlertRuleTelemetryRuleNoData.fromMap,
      ),
      query: pulumi.decodeObjectInput(
        map['query'],
        AlertRuleTelemetryRuleQuery.fromMap,
      ),
    );
  }
}
