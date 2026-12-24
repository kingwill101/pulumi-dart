// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_policy_condition_condition_absent.dart';
import 'alert_policy_condition_condition_matched_log.dart';
import 'alert_policy_condition_condition_monitoring_query_language.dart';
import 'alert_policy_condition_condition_prometheus_query_language.dart';
import 'alert_policy_condition_condition_sql.dart';
import 'alert_policy_condition_condition_threshold.dart';

class const AlertPolicyCondition({
  /// A condition that checks that a time series
  /// continues to receive new data points.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionAbsent?>? conditionAbsent,

  /// A condition that checks for log messages matching given constraints.
  /// If set, no other conditions can be present.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionMatchedLog?>?
  conditionMatchedLog,

  /// A Monitoring Query Language query that outputs a boolean stream
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionMonitoringQueryLanguage?>?
  conditionMonitoringQueryLanguage,

  /// A condition type that allows alert policies to be defined using
  /// Prometheus Query Language (PromQL).
  /// The PrometheusQueryLanguageCondition message contains information
  /// from a Prometheus alerting rule and its associated rule group.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionPrometheusQueryLanguage?>?
  conditionPrometheusQueryLanguage,

  /// A condition that allows alerting policies to be defined using GoogleSQL.
  /// SQL conditions examine a sliding window of logs using GoogleSQL.
  /// Alert policies with SQL conditions may incur additional billing.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionSql?>? conditionSql,

  /// A condition that compares a time series against a
  /// threshold.
  /// Structure is documented below.
  final pulumi.Input<AlertPolicyConditionConditionThreshold?>?
  conditionThreshold,

  /// A short name or phrase used to identify the
  /// condition in dashboards, notifications, and
  /// incidents. To avoid confusion, don't use the same
  /// display name for multiple conditions in the same
  /// policy.
  required final pulumi.Input<String> displayName,

  /// (Output)
  /// The unique resource name for this condition.
  /// Its syntax is:
  /// projects/[PROJECT_ID]/alertPolicies/[POLICY_ID]/conditions/[CONDITION_ID]
  /// [CONDITION_ID] is assigned by Stackdriver Monitoring when
  /// the condition is created as part of a new or updated alerting
  /// policy.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionAbsent':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionAbsent,
            Map<String, dynamic>
          >(conditionAbsent, (value) => value.toMap()),
      'conditionMatchedLog':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionMatchedLog,
            Map<String, dynamic>
          >(conditionMatchedLog, (value) => value.toMap()),
      'conditionMonitoringQueryLanguage':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionMonitoringQueryLanguage,
            Map<String, dynamic>
          >(conditionMonitoringQueryLanguage, (value) => value.toMap()),
      'conditionPrometheusQueryLanguage':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionPrometheusQueryLanguage,
            Map<String, dynamic>
          >(conditionPrometheusQueryLanguage, (value) => value.toMap()),
      'conditionSql':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionSql,
            Map<String, dynamic>
          >(conditionSql, (value) => value.toMap()),
      'conditionThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPolicyConditionConditionThreshold,
            Map<String, dynamic>
          >(conditionThreshold, (value) => value.toMap()),
      'displayName': displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionAbsent: pulumi.decodeOptionalObjectInput(
        map['conditionAbsent'],
        AlertPolicyConditionConditionAbsent.fromMap,
      ),
      conditionMatchedLog: pulumi.decodeOptionalObjectInput(
        map['conditionMatchedLog'],
        AlertPolicyConditionConditionMatchedLog.fromMap,
      ),
      conditionMonitoringQueryLanguage: pulumi.decodeOptionalObjectInput(
        map['conditionMonitoringQueryLanguage'],
        AlertPolicyConditionConditionMonitoringQueryLanguage.fromMap,
      ),
      conditionPrometheusQueryLanguage: pulumi.decodeOptionalObjectInput(
        map['conditionPrometheusQueryLanguage'],
        AlertPolicyConditionConditionPrometheusQueryLanguage.fromMap,
      ),
      conditionSql: pulumi.decodeOptionalObjectInput(
        map['conditionSql'],
        AlertPolicyConditionConditionSql.fromMap,
      ),
      conditionThreshold: pulumi.decodeOptionalObjectInput(
        map['conditionThreshold'],
        AlertPolicyConditionConditionThreshold.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
