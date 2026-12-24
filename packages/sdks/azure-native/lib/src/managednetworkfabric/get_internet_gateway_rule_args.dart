// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_internet_gateway_rule_args_doc}
/// Arguments for getInternetGatewayRule.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_internet_gateway_rule_args_doc}
class const GetInternetGatewayRuleArgs({
  /// Name of the Internet Gateway rule.
  required final pulumi.Input<String> internetGatewayRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'internetGatewayRuleName': internetGatewayRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      internetGatewayRuleName: pulumi.decodeInput(
        map['internetGatewayRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
