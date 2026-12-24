// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_fusion_alert_rule_args_doc}
/// The set of arguments for FusionAlertRule.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_fusion_alert_rule_args_doc}
class const FusionAlertRuleArgs({
  /// The Name of the alert rule template used to create this rule.
  required final pulumi.Input<String> alertRuleTemplateName,

  /// Determines whether this alert rule is enabled or disabled.
  required final pulumi.Input<bool> enabled,

  /// The kind of the alert rule
  /// Expected value is 'Fusion'.
  required final pulumi.Input<String> kind,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Alert rule ID
  final pulumi.Input<String?>? ruleId,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleTemplateName': alertRuleTemplateName,
      'enabled': enabled,
      'kind': kind,
      'resourceGroupName': resourceGroupName,
      'ruleId': ?ruleId,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleTemplateName: pulumi.decodeInput(
        map['alertRuleTemplateName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
