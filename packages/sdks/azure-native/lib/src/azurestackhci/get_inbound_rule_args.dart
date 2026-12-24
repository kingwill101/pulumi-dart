// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_inbound_rule_args_doc}
/// Arguments for getInboundRule.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_inbound_rule_args_doc}
class const GetInboundRuleArgs({
  /// Name of the inbound rule
  required final pulumi.Input<String> inboundRuleName,

  /// Name of the nat gateway
  required final pulumi.Input<String> natGatewayName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundRuleName': inboundRuleName,
      'natGatewayName': natGatewayName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundRuleName: pulumi.decodeInput(
        map['inboundRuleName'],
        pulumi.decodeString,
      ),
      natGatewayName: pulumi.decodeInput(
        map['natGatewayName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
