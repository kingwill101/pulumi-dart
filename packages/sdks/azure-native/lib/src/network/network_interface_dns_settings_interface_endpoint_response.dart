// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS settings of a network interface.
class const NetworkInterfaceDnsSettingsInterfaceEndpointResponse({
  /// If the VM that uses this NIC is part of an Availability Set, then this list will have the union of all DNS servers from all NICs that are part of the Availability Set. This property is what is configured on each of those VMs.
  final pulumi.Input<List<String>?>? appliedDnsServers,

  /// List of DNS servers IP addresses. Use 'AzureProvidedDNS' to switch to azure provided DNS resolution. 'AzureProvidedDNS' value cannot be combined with other IPs, it must be the only value in dnsServers collection.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Relative DNS name for this NIC used for internal communications between VMs in the same virtual network.
  final pulumi.Input<String?>? internalDnsNameLabel,

  /// Even if internalDnsNameLabel is not specified, a DNS entry is created for the primary NIC of the VM. This DNS name can be constructed by concatenating the VM name with the value of internalDomainNameSuffix.
  final pulumi.Input<String?>? internalDomainNameSuffix,

  /// Fully qualified DNS name supporting internal communications between VMs in the same virtual network.
  final pulumi.Input<String?>? internalFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliedDnsServers': ?appliedDnsServers,
      'dnsServers': ?dnsServers,
      'internalDnsNameLabel': ?internalDnsNameLabel,
      'internalDomainNameSuffix': ?internalDomainNameSuffix,
      'internalFqdn': ?internalFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliedDnsServers: pulumi.decodeOptionalInput(
        map['appliedDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      internalDnsNameLabel: pulumi.decodeOptionalInput(
        map['internalDnsNameLabel'],
        pulumi.decodeString,
      ),
      internalDomainNameSuffix: pulumi.decodeOptionalInput(
        map['internalDomainNameSuffix'],
        pulumi.decodeString,
      ),
      internalFqdn: pulumi.decodeOptionalInput(
        map['internalFqdn'],
        pulumi.decodeString,
      ),
    );
  }
}
