// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_match_response.dart';
import 'metric_absence_response.dart';
import 'metric_threshold_response.dart';
import 'monitoring_query_language_condition_response.dart';
import 'prometheus_query_language_condition_response.dart';

/// A condition is a true/false test that determines when an alerting policy should open an incident. If a condition evaluates to true, it signifies that something is wrong.
class const ConditionResponse({
  /// A condition that checks that a time series continues to receive new data points.
  required final pulumi.Input<MetricAbsenceResponse> conditionAbsent,

  /// A condition that checks for log messages matching given constraints. If set, no other conditions can be present.
  required final pulumi.Input<LogMatchResponse> conditionMatchedLog,

  /// A condition that uses the Monitoring Query Language to define alerts.
  required final pulumi.Input<MonitoringQueryLanguageConditionResponse>
  conditionMonitoringQueryLanguage,

  /// A condition that uses the Prometheus query language to define alerts.
  required final pulumi.Input<PrometheusQueryLanguageConditionResponse>
  conditionPrometheusQueryLanguage,

  /// A condition that compares a time series against a threshold.
  required final pulumi.Input<MetricThresholdResponse> conditionThreshold,

  /// A short name or phrase used to identify the condition in dashboards, notifications, and incidents. To avoid confusion, don't use the same display name for multiple conditions in the same policy.
  required final pulumi.Input<String> displayName,

  /// Required if the condition exists. The unique resource name for this condition. Its format is: projects/[PROJECT_ID_OR_NUMBER]/alertPolicies/[POLICY_ID]/conditions/[CONDITION_ID] [CONDITION_ID] is assigned by Cloud Monitoring when the condition is created as part of a new or updated alerting policy.When calling the alertPolicies.create method, do not include the name field in the conditions of the requested alerting policy. Cloud Monitoring creates the condition identifiers and includes them in the new policy.When calling the alertPolicies.update method to update a policy, including a condition name causes the existing condition to be updated. Conditions without names are added to the updated policy. Existing conditions are deleted if they are not updated.Best practice is to preserve [CONDITION_ID] if you make only small changes, such as those to condition thresholds, durations, or trigger values. Otherwise, treat the change as a new condition and let the existing condition be deleted.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionAbsent':
          pulumi.Input.mapInputValue<
            MetricAbsenceResponse,
            Map<String, dynamic>
          >(conditionAbsent, (value) => value.toMap()),
      'conditionMatchedLog':
          pulumi.Input.mapInputValue<LogMatchResponse, Map<String, dynamic>>(
            conditionMatchedLog,
            (value) => value.toMap(),
          ),
      'conditionMonitoringQueryLanguage':
          pulumi.Input.mapInputValue<
            MonitoringQueryLanguageConditionResponse,
            Map<String, dynamic>
          >(conditionMonitoringQueryLanguage, (value) => value.toMap()),
      'conditionPrometheusQueryLanguage':
          pulumi.Input.mapInputValue<
            PrometheusQueryLanguageConditionResponse,
            Map<String, dynamic>
          >(conditionPrometheusQueryLanguage, (value) => value.toMap()),
      'conditionThreshold':
          pulumi.Input.mapInputValue<
            MetricThresholdResponse,
            Map<String, dynamic>
          >(conditionThreshold, (value) => value.toMap()),
      'displayName': displayName,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionAbsent: pulumi.decodeObjectInput(
        map['conditionAbsent'],
        MetricAbsenceResponse.fromMap,
      ),
      conditionMatchedLog: pulumi.decodeObjectInput(
        map['conditionMatchedLog'],
        LogMatchResponse.fromMap,
      ),
      conditionMonitoringQueryLanguage: pulumi.decodeObjectInput(
        map['conditionMonitoringQueryLanguage'],
        MonitoringQueryLanguageConditionResponse.fromMap,
      ),
      conditionPrometheusQueryLanguage: pulumi.decodeObjectInput(
        map['conditionPrometheusQueryLanguage'],
        PrometheusQueryLanguageConditionResponse.fromMap,
      ),
      conditionThreshold: pulumi.decodeObjectInput(
        map['conditionThreshold'],
        MetricThresholdResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
