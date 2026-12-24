// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_pre_rule_args_doc}
/// Arguments for getPreRule.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_pre_rule_args_doc}
class const GetPreRuleArgs({
  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// Pre Rule priority
  required final pulumi.Input<String> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalRulestackName': globalRulestackName,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
    );
  }
}
