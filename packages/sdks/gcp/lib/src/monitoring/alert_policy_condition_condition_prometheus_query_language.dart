// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionPrometheusQueryLanguage({
  /// The alerting rule name of this alert in the corresponding Prometheus
  /// configuration file.
  /// Some external tools may require this field to be populated correctly
  /// in order to refer to the original Prometheus configuration file.
  /// The rule group name and the alert name are necessary to update the
  /// relevant AlertPolicies in case the definition of the rule group changes
  /// in the future.
  /// This field is optional. If this field is not empty, then it must be a
  /// valid Prometheus label name.
  final pulumi.Input<String?>? alertRule,

  /// Whether to disable metric existence validation for this condition.
  /// This allows alerting policies to be defined on metrics that do not yet
  /// exist, improving advanced customer workflows such as configuring
  /// alerting policies using Terraform.
  /// Users with the `monitoring.alertPolicyViewer` role are able to see the
  /// name of the non-existent metric in the alerting policy condition.
  final pulumi.Input<bool?>? disableMetricValidation,

  /// Alerts are considered firing once their PromQL expression evaluated
  /// to be "true" for this long. Alerts whose PromQL expression was not
  /// evaluated to be "true" for long enough are considered pending. The
  /// default value is zero. Must be zero or positive.
  final pulumi.Input<String?>? duration,

  /// How often this rule should be evaluated. Must be a positive multiple
  /// of 30 seconds or missing. The default value is 30 seconds. If this
  /// PrometheusQueryLanguageCondition was generated from a Prometheus
  /// alerting rule, then this value should be taken from the enclosing
  /// rule group.
  final pulumi.Input<String?>? evaluationInterval,

  /// Labels to add to or overwrite in the PromQL query result. Label names
  /// must be valid.
  /// Label values can be templatized by using variables. The only available
  /// variable names are the names of the labels in the PromQL result,
  /// although label names beginning with \_\_ (two "\_") are reserved for
  /// internal use. "labels" may be empty. This field is intended to be used
  /// for organizing and identifying the AlertPolicy.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The PromQL expression to evaluate. Every evaluation cycle this
  /// expression is evaluated at the current time, and all resultant time
  /// series become pending/firing alerts. This field must not be empty.
  required final pulumi.Input<String> query,

  /// The rule group name of this alert in the corresponding Prometheus
  /// configuration file.
  /// Some external tools may require this field to be populated correctly
  /// in order to refer to the original Prometheus configuration file.
  /// The rule group name and the alert name are necessary to update the
  /// relevant AlertPolicies in case the definition of the rule group changes
  /// in the future. This field is optional.
  final pulumi.Input<String?>? ruleGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRule': ?alertRule,
      'disableMetricValidation': ?disableMetricValidation,
      'duration': ?duration,
      'evaluationInterval': ?evaluationInterval,
      'labels': ?labels,
      'query': query,
      'ruleGroup': ?ruleGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRule: pulumi.decodeOptionalInput(
        map['alertRule'],
        pulumi.decodeString,
      ),
      disableMetricValidation: pulumi.decodeOptionalInput(
        map['disableMetricValidation'],
        pulumi.decodeBool,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      evaluationInterval: pulumi.decodeOptionalInput(
        map['evaluationInterval'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      ruleGroup: pulumi.decodeOptionalInput(
        map['ruleGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
