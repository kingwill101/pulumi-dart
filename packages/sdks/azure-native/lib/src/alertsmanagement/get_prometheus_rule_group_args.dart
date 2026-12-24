// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_get_prometheus_rule_group_args_doc}
/// Arguments for getPrometheusRuleGroup.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_get_prometheus_rule_group_args_doc}
class const GetPrometheusRuleGroupArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the rule group.
  required final pulumi.Input<String> ruleGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'ruleGroupName': ruleGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
