// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_post_rule_counters_args_doc}
/// Arguments for getPostRuleCounters.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_post_rule_counters_args_doc}
class const GetPostRuleCountersArgs({
  final pulumi.Input<String?>? firewallName,

  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// Post Rule priority
  required final pulumi.Input<String> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallName': ?firewallName,
      'globalRulestackName': globalRulestackName,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallName: pulumi.decodeOptionalInput(
        map['firewallName'],
        pulumi.decodeString,
      ),
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
    );
  }
}
