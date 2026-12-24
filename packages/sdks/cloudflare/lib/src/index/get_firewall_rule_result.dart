// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFirewallRule.
class const GetFirewallRuleResult({
  /// The action to apply to a matched request. The `log` action is only available on an Enterprise plan.
  /// Available values: "block", "challenge", "js*challenge", "managed*challenge", "allow", "log", "bypass".
  final String? action,

  /// An informative summary of the firewall rule.
  final String? description,

  /// The unique identifier of the firewall rule.
  final String? id,

  /// When true, indicates that the firewall rule is currently paused.
  final bool? paused,

  /// The priority of the rule. Optional value used to define the processing order. A lower number indicates a higher priority. If not provided, rules with a defined priority will be processed before rules without a priority.
  final double? priority,
  final List<String>? products,

  /// A short reference tag. Allows you to select related firewall rules.
  final String? ref,

  /// The unique identifier of the firewall rule.
  final String? ruleId,

  /// Defines an identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'description': ?description,
      'id': ?id,
      'paused': ?paused,
      'priority': ?priority,
      'products': ?products,
      'ref': ?ref,
      'ruleId': ?ruleId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeNumber),
      products: pulumi.decodeOptional(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ref: pulumi.decodeOptional(map['ref'], pulumi.decodeString),
      ruleId: pulumi.decodeOptional(map['ruleId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
