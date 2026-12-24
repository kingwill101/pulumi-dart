// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_waf_get_rate_based_rule_get_rate_based_rule_args_doc}
/// Arguments for getRateBasedRule.
/// {@endtemplate}
/// {@macro pulumi_waf_get_rate_based_rule_get_rate_based_rule_args_doc}
class const GetRateBasedRuleArgs({
  /// Name of the WAF rate based rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
