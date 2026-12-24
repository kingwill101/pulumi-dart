// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prometheus_rule_group_action_response.dart';
import 'prometheus_rule_resolve_configuration_response.dart';

/// An Azure Prometheus alerting or recording rule.
class const PrometheusRuleResponse({
  /// Actions that are performed when the alert rule becomes active, and when an alert condition is resolved.
  final pulumi.Input<List<PrometheusRuleGroupActionResponse>?>? actions,

  /// Alert rule name.
  final pulumi.Input<String?>? alert,

  /// The annotations clause specifies a set of informational labels that can be used to store longer additional information such as alert descriptions or runbook links. The annotation values can be templated.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Enable/disable rule.
  final pulumi.Input<bool?>? enabled,

  /// The PromQL expression to evaluate. https://prometheus.io/docs/prometheus/latest/querying/basics/. Evaluated periodically as given by 'interval', and the result recorded as a new set of time series with the metric name as given by 'record'.
  required final pulumi.Input<String> expression,

  /// The amount of time alert must be active before firing.
  final pulumi.Input<String?>? for_,

  /// Labels to add or overwrite before storing the result.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Recorded metrics name.
  final pulumi.Input<String?>? record,

  /// Defines the configuration for resolving fired alerts. Only relevant for alerts.
  final pulumi.Input<PrometheusRuleResolveConfigurationResponse?>?
  resolveConfiguration,

  /// The severity of the alerts fired by the rule. Must be between 0 and 4.
  final pulumi.Input<int?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrometheusRuleGroupActionResponse>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  PrometheusRuleGroupActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alert': ?alert,
      'annotations': ?annotations,
      'enabled': ?enabled,
      'expression': expression,
      'for': ?for_,
      'labels': ?labels,
      'record': ?record,
      'resolveConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PrometheusRuleResolveConfigurationResponse,
            Map<String, dynamic>
          >(resolveConfiguration, (value) => value.toMap()),
      'severity': ?severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          PrometheusRuleGroupActionResponse.fromMap,
        ),
      ),
      alert: pulumi.decodeOptionalInput(map['alert'], pulumi.decodeString),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      for_: pulumi.decodeOptionalInput(map['for'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      record: pulumi.decodeOptionalInput(map['record'], pulumi.decodeString),
      resolveConfiguration: pulumi.decodeOptionalObjectInput(
        map['resolveConfiguration'],
        PrometheusRuleResolveConfigurationResponse.fromMap,
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
    );
  }
}
