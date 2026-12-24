// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_match.dart';
import 'metric_absence.dart';
import 'metric_threshold.dart';
import 'monitoring_query_language_condition.dart';
import 'prometheus_query_language_condition.dart';

/// A condition is a true/false test that determines when an alerting policy should open an incident. If a condition evaluates to true, it signifies that something is wrong.
class const Condition({
  /// A condition that checks that a time series continues to receive new data points.
  final pulumi.Input<MetricAbsence?>? conditionAbsent,

  /// A condition that checks for log messages matching given constraints. If set, no other conditions can be present.
  final pulumi.Input<LogMatch?>? conditionMatchedLog,

  /// A condition that uses the Monitoring Query Language to define alerts.
  final pulumi.Input<MonitoringQueryLanguageCondition?>?
  conditionMonitoringQueryLanguage,

  /// A condition that uses the Prometheus query language to define alerts.
  final pulumi.Input<PrometheusQueryLanguageCondition?>?
  conditionPrometheusQueryLanguage,

  /// A condition that compares a time series against a threshold.
  final pulumi.Input<MetricThreshold?>? conditionThreshold,

  /// A short name or phrase used to identify the condition in dashboards, notifications, and incidents. To avoid confusion, don't use the same display name for multiple conditions in the same policy.
  final pulumi.Input<String?>? displayName,

  /// Required if the condition exists. The unique resource name for this condition. Its format is: projects/[PROJECT_ID_OR_NUMBER]/alertPolicies/[POLICY_ID]/conditions/[CONDITION_ID] [CONDITION_ID] is assigned by Cloud Monitoring when the condition is created as part of a new or updated alerting policy.When calling the alertPolicies.create method, do not include the name field in the conditions of the requested alerting policy. Cloud Monitoring creates the condition identifiers and includes them in the new policy.When calling the alertPolicies.update method to update a policy, including a condition name causes the existing condition to be updated. Conditions without names are added to the updated policy. Existing conditions are deleted if they are not updated.Best practice is to preserve [CONDITION_ID] if you make only small changes, such as those to condition thresholds, durations, or trigger values. Otherwise, treat the change as a new condition and let the existing condition be deleted.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionAbsent':
          ?pulumi.Input.mapOptionalInputValue<
            MetricAbsence,
            Map<String, dynamic>
          >(conditionAbsent, (value) => value.toMap()),
      'conditionMatchedLog':
          ?pulumi.Input.mapOptionalInputValue<LogMatch, Map<String, dynamic>>(
            conditionMatchedLog,
            (value) => value.toMap(),
          ),
      'conditionMonitoringQueryLanguage':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringQueryLanguageCondition,
            Map<String, dynamic>
          >(conditionMonitoringQueryLanguage, (value) => value.toMap()),
      'conditionPrometheusQueryLanguage':
          ?pulumi.Input.mapOptionalInputValue<
            PrometheusQueryLanguageCondition,
            Map<String, dynamic>
          >(conditionPrometheusQueryLanguage, (value) => value.toMap()),
      'conditionThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            MetricThreshold,
            Map<String, dynamic>
          >(conditionThreshold, (value) => value.toMap()),
      'displayName': ?displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionAbsent: pulumi.decodeOptionalObjectInput(
        map['conditionAbsent'],
        MetricAbsence.fromMap,
      ),
      conditionMatchedLog: pulumi.decodeOptionalObjectInput(
        map['conditionMatchedLog'],
        LogMatch.fromMap,
      ),
      conditionMonitoringQueryLanguage: pulumi.decodeOptionalObjectInput(
        map['conditionMonitoringQueryLanguage'],
        MonitoringQueryLanguageCondition.fromMap,
      ),
      conditionPrometheusQueryLanguage: pulumi.decodeOptionalObjectInput(
        map['conditionPrometheusQueryLanguage'],
        PrometheusQueryLanguageCondition.fromMap,
      ),
      conditionThreshold: pulumi.decodeOptionalObjectInput(
        map['conditionThreshold'],
        MetricThreshold.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
