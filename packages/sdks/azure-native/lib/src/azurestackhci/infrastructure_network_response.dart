// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_pools_response.dart';

/// The InfrastructureNetwork of a AzureStackHCI Cluster.
class const InfrastructureNetworkResponse({
  /// IPv4 address of the DNS servers in your environment.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Default gateway that should be used for the provided IP address space.
  final pulumi.Input<String?>? gateway,

  /// Range of IP addresses from which addresses are allocated for nodes within a subnet.
  final pulumi.Input<List<IpPoolsResponse>?>? ipPools,

  /// Subnet mask that matches the provided IP address space.
  final pulumi.Input<String?>? subnetMask,

  /// Allows customers to use DHCP for Hosts and Cluster IPs. If not declared, the deployment will default to static IPs. When true, GW and DNS servers are not required
  final pulumi.Input<bool?>? useDhcp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'ipPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpPoolsResponse>,
            List<Map<String, dynamic>>
          >(
            ipPools,
            (value) =>
                pulumi.Input.encodeList<IpPoolsResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'subnetMask': ?subnetMask,
      'useDhcp': ?useDhcp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      ipPools: pulumi.decodeOptionalInput(
        map['ipPools'],
        (value) => pulumi.decodeObjectList(value, IpPoolsResponse.fromMap),
      ),
      subnetMask: pulumi.decodeOptionalInput(
        map['subnetMask'],
        pulumi.decodeString,
      ),
      useDhcp: pulumi.decodeOptionalInput(map['useDhcp'], pulumi.decodeBool),
    );
  }
}
