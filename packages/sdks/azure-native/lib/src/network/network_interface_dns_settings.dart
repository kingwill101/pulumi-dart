// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS settings of a network interface.
class const NetworkInterfaceDnsSettings({
  /// List of DNS servers IP addresses. Use 'AzureProvidedDNS' to switch to azure provided DNS resolution. 'AzureProvidedDNS' value cannot be combined with other IPs, it must be the only value in dnsServers collection.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Relative DNS name for this NIC used for internal communications between VMs in the same virtual network.
  final pulumi.Input<String?>? internalDnsNameLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'internalDnsNameLabel': ?internalDnsNameLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalDnsNameLabel: pulumi.decodeOptionalInput(
        map['internalDnsNameLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
