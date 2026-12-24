// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_network_tap_rule_args_doc}
/// Arguments for getNetworkTapRule.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_network_tap_rule_args_doc}
class const GetNetworkTapRuleArgs({
  /// Name of the Network Tap Rule.
  required final pulumi.Input<String> networkTapRuleName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkTapRuleName': networkTapRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTapRuleName: pulumi.decodeInput(
        map['networkTapRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
