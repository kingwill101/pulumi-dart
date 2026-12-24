// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_state.dart';
import 'suppression_alerts_scope.dart';

/// {@template pulumi_security_alerts_suppression_rule_args_doc}
/// The set of arguments for AlertsSuppressionRule.
/// {@endtemplate}
/// {@macro pulumi_security_alerts_suppression_rule_args_doc}
class const AlertsSuppressionRuleArgs({
  /// Type of the alert to automatically suppress. For all alert types, use '*'
  required final pulumi.Input<String> alertType,

  /// The unique name of the suppression alert rule
  final pulumi.Input<String?>? alertsSuppressionRuleName,

  /// Any comment regarding the rule
  final pulumi.Input<String?>? comment,

  /// Expiration date of the rule, if value is not provided or provided as null there will no expiration at all
  final pulumi.Input<String?>? expirationDateUtc,

  /// The reason for dismissing the alert
  required final pulumi.Input<String> reason,

  /// Possible states of the rule
  required final pulumi.Input<RuleState> state,

  /// The suppression conditions
  final pulumi.Input<SuppressionAlertsScope?>? suppressionAlertsScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertType': alertType,
      'alertsSuppressionRuleName': ?alertsSuppressionRuleName,
      'comment': ?comment,
      'expirationDateUtc': ?expirationDateUtc,
      'reason': reason,
      'state': pulumi.Input.mapInputValue<RuleState, String>(
        state,
        (value) => value.wireValue,
      ),
      'suppressionAlertsScope':
          ?pulumi.Input.mapOptionalInputValue<
            SuppressionAlertsScope,
            Map<String, dynamic>
          >(suppressionAlertsScope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertType: pulumi.decodeInput(map['alertType'], pulumi.decodeString),
      alertsSuppressionRuleName: pulumi.decodeOptionalInput(
        map['alertsSuppressionRuleName'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      expirationDateUtc: pulumi.decodeOptionalInput(
        map['expirationDateUtc'],
        pulumi.decodeString,
      ),
      reason: pulumi.decodeInput(map['reason'], pulumi.decodeString),
      state: pulumi.decodeEnumInput(map['state'], RuleState.fromValue),
      suppressionAlertsScope: pulumi.decodeOptionalObjectInput(
        map['suppressionAlertsScope'],
        SuppressionAlertsScope.fromMap,
      ),
    );
  }
}
