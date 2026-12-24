// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_inbound_nat_rule_args_doc}
/// Arguments for getInboundNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_get_inbound_nat_rule_args_doc}
class const GetInboundNatRuleArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the inbound NAT rule.
  required final pulumi.Input<String> inboundNatRuleName,

  /// The name of the load balancer.
  required final pulumi.Input<String> loadBalancerName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'inboundNatRuleName': inboundNatRuleName,
      'loadBalancerName': loadBalancerName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      inboundNatRuleName: pulumi.decodeInput(
        map['inboundNatRuleName'],
        pulumi.decodeString,
      ),
      loadBalancerName: pulumi.decodeInput(
        map['loadBalancerName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
