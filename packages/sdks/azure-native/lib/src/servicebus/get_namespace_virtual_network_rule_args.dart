// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicebus_get_namespace_virtual_network_rule_args_doc}
/// Arguments for getNamespaceVirtualNetworkRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_get_namespace_virtual_network_rule_args_doc}
class const GetNamespaceVirtualNetworkRuleArgs({
  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// The Virtual Network Rule name.
  required final pulumi.Input<String> virtualNetworkRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkRuleName': virtualNetworkRuleName,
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
      virtualNetworkRuleName: pulumi.decodeInput(
        map['virtualNetworkRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
