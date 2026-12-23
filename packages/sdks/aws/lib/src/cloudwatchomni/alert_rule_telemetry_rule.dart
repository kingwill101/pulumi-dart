// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_rule_telemetry_rule_condition.dart';
import 'alert_rule_telemetry_rule_evaluation.dart';
import 'alert_rule_telemetry_rule_no_data.dart';
import 'alert_rule_telemetry_rule_query.dart';

class AlertRuleTelemetryRule {
  /// Condition that determines when the alert fires. See below.
  final pulumi.Input<AlertRuleTelemetryRuleCondition> condition;
  /// Evaluation cadence and durations. See below.
  final pulumi.Input<AlertRuleTelemetryRuleEvaluation> evaluation;
  /// How the alert behaves when the query returns no data. See below.
  final pulumi.Input<AlertRuleTelemetryRuleNoData> noData;
  /// Query to evaluate. See below.
  final pulumi.Input<AlertRuleTelemetryRuleQuery> query;

  /// Creates a new [AlertRuleTelemetryRule].
  /// [condition] Condition that determines when the alert fires. See below.
  /// [evaluation] Evaluation cadence and durations. See below.
  /// [noData] How the alert behaves when the query returns no data. See below.
  /// [query] Query to evaluate. See below.
  const AlertRuleTelemetryRule({
    required this.condition,
    required this.evaluation,
    required this.noData,
    required this.query,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': pulumi.Input.mapInputValue<AlertRuleTelemetryRuleCondition, Map<String, dynamic>>(condition, (value) => value.toMap()),
      'evaluation': pulumi.Input.mapInputValue<AlertRuleTelemetryRuleEvaluation, Map<String, dynamic>>(evaluation, (value) => value.toMap()),
      'noData': pulumi.Input.mapInputValue<AlertRuleTelemetryRuleNoData, Map<String, dynamic>>(noData, (value) => value.toMap()),
      'query': pulumi.Input.mapInputValue<AlertRuleTelemetryRuleQuery, Map<String, dynamic>>(query, (value) => value.toMap()),
    };
  }

  factory AlertRuleTelemetryRule.fromMap(Map<String, dynamic> map) {
    return AlertRuleTelemetryRule(
      condition: pulumi.Input.fromValue(AlertRuleTelemetryRuleCondition.fromMap((map['condition']! as Map).cast<String, dynamic>())),
      evaluation: pulumi.Input.fromValue(AlertRuleTelemetryRuleEvaluation.fromMap((map['evaluation']! as Map).cast<String, dynamic>())),
      noData: pulumi.Input.fromValue(AlertRuleTelemetryRuleNoData.fromMap((map['noData']! as Map).cast<String, dynamic>())),
      query: pulumi.Input.fromValue(AlertRuleTelemetryRuleQuery.fromMap((map['query']! as Map).cast<String, dynamic>())),
    );
  }
}
