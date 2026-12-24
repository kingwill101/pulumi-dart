// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_alerts_suppression_rule_args_doc}
/// Arguments for getAlertsSuppressionRule.
/// {@endtemplate}
/// {@macro pulumi_security_get_alerts_suppression_rule_args_doc}
class const GetAlertsSuppressionRuleArgs({
  /// The unique name of the suppression alert rule
  required final pulumi.Input<String> alertsSuppressionRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertsSuppressionRuleName': alertsSuppressionRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertsSuppressionRuleName: pulumi.decodeInput(
        map['alertsSuppressionRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
