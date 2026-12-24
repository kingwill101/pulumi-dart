// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_network_dns_servers_virtual_network_dns_servers_args_doc}
/// The set of arguments for VirtualNetworkDnsServers.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_dns_servers_virtual_network_dns_servers_args_doc}
class const VirtualNetworkDnsServersArgs({
  /// List of IP addresses of DNS servers
  final pulumi.Input<List<String>?>? dnsServers,

  /// The ID of the Virtual Network that should be linked to the DNS Zone. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
