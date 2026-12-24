// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_prometheus_rule_group_rule_action.dart';
import 'alert_prometheus_rule_group_rule_alert_resolution.dart';

class const AlertPrometheusRuleGroupRule({
  /// An `action` block as defined below.
  final pulumi.Input<List<AlertPrometheusRuleGroupRuleAction>?>? actions,

  /// Specifies the Alert rule name.
  final pulumi.Input<String?>? alert,

  /// An `alertResolution` block as defined below.
  final pulumi.Input<AlertPrometheusRuleGroupRuleAlertResolution?>?
  alertResolution,

  /// Specifies a set of informational labels that can be used to store longer additional information such as alert descriptions or runbook links.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Is this rule enabled? Possible values are `true` and `false`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the Prometheus Query Language expression to evaluate. For more details see [this doc](https://prometheus.io/docs/prometheus/latest/querying/basics). Evaluate at the period given by `interval` and record the result as a new set of time series with the metric name given by `record`.
  required final pulumi.Input<String> expression,

  /// Specifies the amount of time alert must be active before firing, represented in ISO 8601 duration format.
  final pulumi.Input<String?>? for_,

  /// Specifies the labels to add or overwrite before storing the result.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Specifies the recorded metrics name.
  final pulumi.Input<String?>? record,

  /// Specifies the severity of the alerts fired by the rule. Possible values are between 0 and 4.
  final pulumi.Input<int?>? severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertPrometheusRuleGroupRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  AlertPrometheusRuleGroupRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alert': ?alert,
      'alertResolution':
          ?pulumi.Input.mapOptionalInputValue<
            AlertPrometheusRuleGroupRuleAlertResolution,
            Map<String, dynamic>
          >(alertResolution, (value) => value.toMap()),
      'annotations': ?annotations,
      'enabled': ?enabled,
      'expression': expression,
      'for': ?for_,
      'labels': ?labels,
      'record': ?record,
      'severity': ?severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertPrometheusRuleGroupRuleAction.fromMap,
        ),
      ),
      alert: pulumi.decodeOptionalInput(map['alert'], pulumi.decodeString),
      alertResolution: pulumi.decodeOptionalObjectInput(
        map['alertResolution'],
        AlertPrometheusRuleGroupRuleAlertResolution.fromMap,
      ),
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
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
    );
  }
}
