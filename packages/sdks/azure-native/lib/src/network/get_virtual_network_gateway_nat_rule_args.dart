// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_virtual_network_gateway_nat_rule_args_doc}
/// Arguments for getVirtualNetworkGatewayNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_get_virtual_network_gateway_nat_rule_args_doc}
class const GetVirtualNetworkGatewayNatRuleArgs({
  /// The name of the nat rule.
  required final pulumi.Input<String> natRuleName,

  /// The resource group name of the Virtual Network Gateway.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the gateway.
  required final pulumi.Input<String> virtualNetworkGatewayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natRuleName': natRuleName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkGatewayName': virtualNetworkGatewayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natRuleName: pulumi.decodeInput(map['natRuleName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayName: pulumi.decodeInput(
        map['virtualNetworkGatewayName'],
        pulumi.decodeString,
      ),
    );
  }
}
