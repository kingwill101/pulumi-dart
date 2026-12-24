// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datalakestore_virtual_network_rule_args_doc}
/// The set of arguments for VirtualNetworkRule.
/// {@endtemplate}
/// {@macro pulumi_datalakestore_virtual_network_rule_args_doc}
class const VirtualNetworkRuleArgs({
  /// The name of the Data Lake Store account.
  required final pulumi.Input<String> accountName,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource identifier for the subnet.
  required final pulumi.Input<String> subnetId,

  /// The name of the virtual network rule to create or update.
  final pulumi.Input<String?>? virtualNetworkRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'subnetId': subnetId,
      'virtualNetworkRuleName': ?virtualNetworkRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      virtualNetworkRuleName: pulumi.decodeOptionalInput(
        map['virtualNetworkRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
