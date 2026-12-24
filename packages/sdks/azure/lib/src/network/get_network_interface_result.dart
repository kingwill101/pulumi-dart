// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_interface_ip_configuration.dart';

/// Result data returned by getNetworkInterface.
class const GetNetworkInterfaceResult({
  /// Indicates if accelerated networking is set on the specified Network Interface.
  final bool? acceleratedNetworkingEnabled,

  /// List of DNS servers applied to the specified Network Interface.
  final List<String>? appliedDnsServers,

  /// The list of DNS servers used by the specified Network Interface.
  final List<String>? dnsServers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The internal DNS name label of the specified Network Interface.
  final String? internalDnsNameLabel,

  /// One or more `ipConfiguration` blocks as defined below.
  final List<GetNetworkInterfaceIpConfiguration>? ipConfigurations,

  /// Indicate if IP forwarding is set on the specified Network Interface.
  final bool? ipForwardingEnabled,

  /// The location of the specified Network Interface.
  final String? location,

  /// The MAC address used by the specified Network Interface.
  final String? macAddress,

  /// The name of the IP Configuration.
  final String? name,

  /// The ID of the network security group associated to the specified Network Interface.
  final String? networkSecurityGroupId,

  /// The Private IP Address assigned to this Network Interface.
  final String? privateIpAddress,

  /// The list of private IP addresses associates to the specified Network Interface.
  final List<String>? privateIpAddresses,
  final String? resourceGroupName,

  /// List the tags associated to the specified Network Interface.
  final Map<String, String>? tags,

  /// The ID of the virtual machine that the specified Network Interface is attached to.
  final String? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkingEnabled': ?acceleratedNetworkingEnabled,
      'appliedDnsServers': ?appliedDnsServers,
      'dnsServers': ?dnsServers,
      'id': ?id,
      'internalDnsNameLabel': ?internalDnsNameLabel,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInterfaceIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipForwardingEnabled': ?ipForwardingEnabled,
      'location': ?location,
      'macAddress': ?macAddress,
      'name': ?name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkingEnabled: pulumi.decodeOptional(
        map['acceleratedNetworkingEnabled'],
        pulumi.decodeBool,
      ),
      appliedDnsServers: pulumi.decodeOptional(
        map['appliedDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptional(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      internalDnsNameLabel: pulumi.decodeOptional(
        map['internalDnsNameLabel'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInterfaceIpConfiguration.fromMap,
        ),
      ),
      ipForwardingEnabled: pulumi.decodeOptional(
        map['ipForwardingEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      macAddress: pulumi.decodeOptional(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptional(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptional(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptional(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineId: pulumi.decodeOptional(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
