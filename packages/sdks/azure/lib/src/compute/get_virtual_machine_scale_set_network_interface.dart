// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_machine_scale_set_network_interface_ip_configuration.dart';

class const GetVirtualMachineScaleSetNetworkInterface({
  /// The auxiliary mode for the network interface.
  required final pulumi.Input<String> auxiliaryMode,

  /// The auxiliary SKU for the network interface.
  required final pulumi.Input<String> auxiliarySku,

  /// An array of the DNS servers in use.
  required final pulumi.Input<List<String>> dnsServers,

  /// Whether accelerated networking is enabled.
  required final pulumi.Input<bool> enableAcceleratedNetworking,

  /// Whether IP forwarding is enabled on this NIC.
  required final pulumi.Input<bool> enableIpForwarding,

  /// An `ipConfiguration` block as defined below.
  required final pulumi.Input<
    List<GetVirtualMachineScaleSetNetworkInterfaceIpConfiguration>
  >
  ipConfigurations,

  /// The name of this Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The identifier for the network security group.
  required final pulumi.Input<String> networkSecurityGroupId,

  /// If this ipConfiguration is the primary one.
  required final pulumi.Input<bool> primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': auxiliaryMode,
      'auxiliarySku': auxiliarySku,
      'dnsServers': dnsServers,
      'enableAcceleratedNetworking': enableAcceleratedNetworking,
      'enableIpForwarding': enableIpForwarding,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<GetVirtualMachineScaleSetNetworkInterfaceIpConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualMachineScaleSetNetworkInterfaceIpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'networkSecurityGroupId': networkSecurityGroupId,
      'primary': primary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryMode: pulumi.decodeInput(
        map['auxiliaryMode'],
        pulumi.decodeString,
      ),
      auxiliarySku: pulumi.decodeInput(
        map['auxiliarySku'],
        pulumi.decodeString,
      ),
      dnsServers: pulumi.decodeInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableAcceleratedNetworking: pulumi.decodeInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableIpForwarding: pulumi.decodeInput(
        map['enableIpForwarding'],
        pulumi.decodeBool,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualMachineScaleSetNetworkInterfaceIpConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroupId: pulumi.decodeInput(
        map['networkSecurityGroupId'],
        pulumi.decodeString,
      ),
      primary: pulumi.decodeInput(map['primary'], pulumi.decodeBool),
    );
  }
}
