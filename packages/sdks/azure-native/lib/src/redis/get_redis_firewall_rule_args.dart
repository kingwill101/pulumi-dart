// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redis_get_redis_firewall_rule_args_doc}
/// Arguments for getRedisFirewallRule.
/// {@endtemplate}
/// {@macro pulumi_redis_get_redis_firewall_rule_args_doc}
class const GetRedisFirewallRuleArgs({
  /// The name of the Redis cache.
  required final pulumi.Input<String> cacheName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the firewall rule.
  required final pulumi.Input<String> ruleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheName': cacheName,
      'resourceGroupName': resourceGroupName,
      'ruleName': ruleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheName: pulumi.decodeInput(map['cacheName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
    );
  }
}
