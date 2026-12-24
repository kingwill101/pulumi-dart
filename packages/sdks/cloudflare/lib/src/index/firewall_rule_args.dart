// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_rule_action.dart';
import 'firewall_rule_filter.dart';

/// {@template pulumi_index_firewall_rule_firewall_rule_args_doc}
/// The set of arguments for FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_index_firewall_rule_firewall_rule_args_doc}
class const FirewallRuleArgs({
  /// The action to perform when the threshold of matched traffic within the configured period is exceeded.
  required final pulumi.Input<FirewallRuleAction> action,
  required final pulumi.Input<FirewallRuleFilter> filter,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<FirewallRuleAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'filter':
          pulumi.Input.mapInputValue<FirewallRuleFilter, Map<String, dynamic>>(
            filter,
            (value) => value.toMap(),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        FirewallRuleAction.fromMap,
      ),
      filter: pulumi.decodeObjectInput(
        map['filter'],
        FirewallRuleFilter.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
