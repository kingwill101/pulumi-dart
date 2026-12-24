// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ip_configuration.dart';

/// Input properties used for looking up and filtering NetworkInterface resources.
class const NetworkInterfaceState({
  /// Should Accelerated Networking be enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** Only certain Virtual Machine sizes are supported for Accelerated Networking - [more information can be found in this document](https://docs.microsoft.com/azure/virtual-network/create-vm-accelerated-networking-cli).
  ///
  /// &gt; **Note:** To use Accelerated Networking in an Availability Set, the Availability Set must be deployed onto an Accelerated Networking enabled cluster.
  final pulumi.Input<bool?>? acceleratedNetworkingEnabled,

  /// If the Virtual Machine using this Network Interface is part of an Availability Set, then this list will have the union of all DNS servers from all Network Interfaces that are part of the Availability Set.
  final pulumi.Input<List<String>?>? appliedDnsServers,

  /// Specifies the auxiliary mode used to enable network high-performance feature on Network Virtual Appliances (NVAs). This feature offers competitive performance in Connections Per Second (CPS) optimization, along with improvements to handling large amounts of simultaneous connections. Possible values are `AcceleratedConnections`, `Floating`, `MaxConnections` and `None`.
  ///
  /// &gt; **Note:** `auxiliaryMode` is in **Preview** and requires that the preview is enabled - [more information can be found in the Azure documentation](https://learn.microsoft.com/azure/networking/nva-accelerated-connections#prerequisites).
  final pulumi.Input<String?>? auxiliaryMode,

  /// Specifies the SKU used for the network high-performance feature on Network Virtual Appliances (NVAs). Possible values are `A8`, `A4`, `A1`, `A2` and `None`.
  ///
  /// &gt; **Note:** `auxiliarySku` is in **Preview** and requires that the preview is enabled - [more information can be found in the Azure documentation](https://learn.microsoft.com/azure/networking/nva-accelerated-connections#prerequisites).
  final pulumi.Input<String?>? auxiliarySku,

  /// A list of IP Addresses defining the DNS Servers which should be used for this Network Interface.
  ///
  /// &gt; **Note:** Configuring DNS Servers on the Network Interface will override the DNS Servers defined on the Virtual Network.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Specifies the Edge Zone within the Azure Region where this Network Interface should exist. Changing this forces a new Network Interface to be created.
  final pulumi.Input<String?>? edgeZone,

  /// The (relative) DNS Name used for internal communications between Virtual Machines in the same Virtual Network.
  final pulumi.Input<String?>? internalDnsNameLabel,

  /// Even if `internalDnsNameLabel` is not specified, a DNS entry is created for the primary NIC of the VM. This DNS name can be constructed by concatenating the VM name with the value of `internalDomainNameSuffix`.
  final pulumi.Input<String?>? internalDomainNameSuffix,

  /// One or more `ipConfiguration` blocks as defined below.
  final pulumi.Input<List<NetworkInterfaceIpConfiguration>?>? ipConfigurations,

  /// Should IP Forwarding be enabled? Defaults to `false`.
  final pulumi.Input<bool?>? ipForwardingEnabled,

  /// The location where the Network Interface should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The Media Access Control (MAC) Address of the Network Interface.
  final pulumi.Input<String?>? macAddress,

  /// The name of the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The first private IP address of the network interface.
  final pulumi.Input<String?>? privateIpAddress,

  /// The private IP addresses of the network interface.
  final pulumi.Input<List<String>?>? privateIpAddresses,

  /// The name of the Resource Group in which to create the Network Interface. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Virtual Machine which this Network Interface is connected to.
  final pulumi.Input<String?>? virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratedNetworkingEnabled': ?acceleratedNetworkingEnabled,
      'appliedDnsServers': ?appliedDnsServers,
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'dnsServers': ?dnsServers,
      'edgeZone': ?edgeZone,
      'internalDnsNameLabel': ?internalDnsNameLabel,
      'internalDomainNameSuffix': ?internalDomainNameSuffix,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipForwardingEnabled': ?ipForwardingEnabled,
      'location': ?location,
      'macAddress': ?macAddress,
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'privateIpAddresses': ?privateIpAddresses,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'virtualMachineId': ?virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratedNetworkingEnabled: pulumi.decodeOptionalInput(
        map['acceleratedNetworkingEnabled'],
        pulumi.decodeBool,
      ),
      appliedDnsServers: pulumi.decodeOptionalInput(
        map['appliedDnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      auxiliaryMode: pulumi.decodeOptionalInput(
        map['auxiliaryMode'],
        pulumi.decodeString,
      ),
      auxiliarySku: pulumi.decodeOptionalInput(
        map['auxiliarySku'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edgeZone: pulumi.decodeOptionalInput(
        map['edgeZone'],
        pulumi.decodeString,
      ),
      internalDnsNameLabel: pulumi.decodeOptionalInput(
        map['internalDnsNameLabel'],
        pulumi.decodeString,
      ),
      internalDomainNameSuffix: pulumi.decodeOptionalInput(
        map['internalDomainNameSuffix'],
        pulumi.decodeString,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceIpConfiguration.fromMap,
        ),
      ),
      ipForwardingEnabled: pulumi.decodeOptionalInput(
        map['ipForwardingEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualMachineId: pulumi.decodeOptionalInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
