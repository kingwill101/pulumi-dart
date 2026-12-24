// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_namespace_virtual_network_rule_args_doc}
/// The set of arguments for NamespaceVirtualNetworkRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_namespace_virtual_network_rule_args_doc}
class const NamespaceVirtualNetworkRuleArgs({
  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The Virtual Network Rule name.
  final pulumi.Input<String?>? virtualNetworkRuleName,

  /// Resource ID of Virtual Network Subnet
  final pulumi.Input<String?>? virtualNetworkSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkRuleName': ?virtualNetworkRuleName,
      'virtualNetworkSubnetId': ?virtualNetworkSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualNetworkRuleName: pulumi.decodeOptionalInput(
        map['virtualNetworkRuleName'],
        pulumi.decodeString,
      ),
      virtualNetworkSubnetId: pulumi.decodeOptionalInput(
        map['virtualNetworkSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
