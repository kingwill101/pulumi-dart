// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_network_interface_ip_configuration.dart';

class const OrchestratedVirtualMachineScaleSetNetworkInterface({
  /// Specifies the auxiliary mode used to enable network high-performance feature on Network Virtual Appliances (NVAs). This feature offers competitive performance in Connections Per Second (CPS) optimization, along with improvements to handling large amounts of simultaneous connections. Possible values are `AcceleratedConnections` and `Floating`.
  ///
  /// &gt; **Note:** `auxiliaryMode` is in **Preview** and requires that the prerequisites are enabled - [more information can be found in the Azure documentation](https://learn.microsoft.com/azure/networking/nva-accelerated-connections#prerequisites).
  final pulumi.Input<String?>? auxiliaryMode,

  /// Specifies the SKU used for the network high-performance feature on Network Virtual Appliances (NVAs). Possible values are `A1`, `A2`, `A4`, and `A8`.
  ///
  /// &gt; **Note:** `auxiliarySku` is in **Preview** and requires that the prerequisites are enabled - [more information can be found in the Azure documentation](https://learn.microsoft.com/azure/networking/nva-accelerated-connections#prerequisites).
  ///
  /// &gt; **Note:** `auxiliaryMode` and `auxiliarySku` must be specified together, and both fields require `networkApiVersion` later than `2020-11-01`.
  final pulumi.Input<String?>? auxiliarySku,

  /// A list of IP Addresses of DNS Servers which should be assigned to the Network Interface.
  final pulumi.Input<List<String>?>? dnsServers,

  /// Does this Network Interface support Accelerated Networking? Possible values are `true` and `false`. Defaults to `false`.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Does this Network Interface support IP Forwarding? Possible values are `true` and `false`. Defaults to `false`.
  final pulumi.Input<bool?>? enableIpForwarding,

  /// One or more `ipConfiguration` blocks as defined above.
  required final pulumi.Input<
    List<OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration>
  >
  ipConfigurations,

  /// The Name which should be used for this Network Interface. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// The ID of a Network Security Group which should be assigned to this Network Interface.
  final pulumi.Input<String?>? networkSecurityGroupId,

  /// Is this the Primary IP Configuration? Possible values are `true` and `false`. Defaults to `false`.
  ///
  /// &gt; **Note:** If multiple `networkInterface` blocks are specified, one must be set to `primary`.
  final pulumi.Input<bool?>? primary,

  /// A mapping of tags to assign to the Network Interface created by this Network Interface Configuration.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'dnsServers': ?dnsServers,
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableIpForwarding': ?enableIpForwarding,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<
              OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'networkSecurityGroupId': ?networkSecurityGroupId,
      'primary': ?primary,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIpForwarding: pulumi.decodeOptionalInput(
        map['enableIpForwarding'],
        pulumi.decodeBool,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OrchestratedVirtualMachineScaleSetNetworkInterfaceIpConfiguration
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeOptionalInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
