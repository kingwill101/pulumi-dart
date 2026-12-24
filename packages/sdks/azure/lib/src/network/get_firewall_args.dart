// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_firewall_get_firewall_args_doc}
/// Arguments for getFirewall.
/// {@endtemplate}
/// {@macro pulumi_network_get_firewall_get_firewall_args_doc}
class const GetFirewallArgs({
  /// Whether DNS proxy is enabled. It will forward DNS requests to the DNS servers when it is `true`.
  final pulumi.Input<bool?>? dnsProxyEnabled,

  /// The name of the Azure Firewall.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group in which the Azure Firewall exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsProxyEnabled': ?dnsProxyEnabled,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsProxyEnabled: pulumi.decodeOptionalInput(
        map['dnsProxyEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
