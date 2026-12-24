// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_nat_rule_args_doc}
/// Arguments for getNatRule.
/// {@endtemplate}
/// {@macro pulumi_network_get_nat_rule_args_doc}
class const GetNatRuleArgs({
  /// The name of the gateway.
  required final pulumi.Input<String> gatewayName,

  /// The name of the nat rule.
  required final pulumi.Input<String> natRuleName,

  /// The resource group name of the VpnGateway.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gatewayName': gatewayName,
      'natRuleName': natRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      natRuleName: pulumi.decodeInput(map['natRuleName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
