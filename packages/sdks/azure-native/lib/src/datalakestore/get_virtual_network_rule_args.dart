// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakestore_get_virtual_network_rule_args_doc}
/// Arguments for getVirtualNetworkRule.
/// {@endtemplate}
/// {@macro pulumi_datalakestore_get_virtual_network_rule_args_doc}
class const GetVirtualNetworkRuleArgs({
  /// The name of the Data Lake Store account.
  required final pulumi.Input<String> accountName,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the virtual network rule to retrieve.
  required final pulumi.Input<String> virtualNetworkRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'virtualNetworkRuleName': virtualNetworkRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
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
