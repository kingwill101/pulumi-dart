// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_firewall_rule_args_doc}
/// The set of arguments for FirewallRule.
/// {@endtemplate}
/// {@macro pulumi_redis_firewall_rule_args_doc}
class const FirewallRuleArgs({
  /// The name of the Redis cache.
  required final pulumi.Input<String> cacheName,

  /// highest IP address included in the range
  required final pulumi.Input<String> endIP,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the firewall rule.
  final pulumi.Input<String?>? ruleName,

  /// lowest IP address included in the range
  required final pulumi.Input<String> startIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheName': cacheName,
      'endIP': endIP,
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'startIP': startIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      endIP: pulumi.decodeInput(map['endIP'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      startIP: pulumi.decodeInput(map['startIP'], pulumi.decodeString),
    );
  }
}
