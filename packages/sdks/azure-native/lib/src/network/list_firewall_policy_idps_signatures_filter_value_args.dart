// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_list_firewall_policy_idps_signatures_filter_value_args_doc}
/// Arguments for listFirewallPolicyIdpsSignaturesFilterValue.
/// {@endtemplate}
/// {@macro pulumi_network_list_firewall_policy_idps_signatures_filter_value_args_doc}
class const ListFirewallPolicyIdpsSignaturesFilterValueArgs({
  /// Describes the name of the column which values will be returned
  final pulumi.Input<String?>? filterName,

  /// The name of the Firewall Policy.
  required final pulumi.Input<String> firewallPolicyName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterName': ?filterName,
      'firewallPolicyName': firewallPolicyName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterName: pulumi.decodeOptionalInput(
        map['filterName'],
        pulumi.decodeString,
      ),
      firewallPolicyName: pulumi.decodeInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
