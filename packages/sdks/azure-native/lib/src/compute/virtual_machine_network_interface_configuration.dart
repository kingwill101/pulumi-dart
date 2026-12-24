// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';
import 'virtual_machine_network_interface_dns_settings_configuration.dart';
import 'virtual_machine_network_interface_ipconfiguration.dart';

/// Describes a virtual machine network interface configurations.
class const VirtualMachineNetworkInterfaceConfiguration({
  /// Specifies whether the Auxiliary mode is enabled for the Network Interface resource.
  final pulumi.Input<dynamic>? auxiliaryMode,

  /// Specifies whether the Auxiliary sku is enabled for the Network Interface resource.
  final pulumi.Input<dynamic>? auxiliarySku,

  /// Specify what happens to the network interface when the VM is deleted
  final pulumi.Input<dynamic>? deleteOption,

  /// Specifies whether the network interface is disabled for tcp state tracking.
  final pulumi.Input<bool?>? disableTcpStateTracking,

  /// The dns settings to be applied on the network interfaces.
  final pulumi.Input<VirtualMachineNetworkInterfaceDnsSettingsConfiguration?>?
  dnsSettings,
  final pulumi.Input<SubResource?>? dscpConfiguration,

  /// Specifies whether the network interface is accelerated networking-enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Specifies whether the network interface is FPGA networking-enabled.
  final pulumi.Input<bool?>? enableFpga,

  /// Whether IP forwarding enabled on this NIC.
  final pulumi.Input<bool?>? enableIPForwarding,

  /// Specifies the IP configurations of the network interface.
  required final pulumi.Input<
    List<VirtualMachineNetworkInterfaceIPConfiguration>
  >
  ipConfigurations,

  /// The network interface configuration name.
  required final pulumi.Input<String> name,

  /// The network security group.
  final pulumi.Input<SubResource?>? networkSecurityGroup,

  /// Specifies the primary network interface in case the virtual machine has more than 1 network interface.
  final pulumi.Input<bool?>? primary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryMode': ?auxiliaryMode,
      'auxiliarySku': ?auxiliarySku,
      'deleteOption': ?deleteOption,
      'disableTcpStateTracking': ?disableTcpStateTracking,
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineNetworkInterfaceDnsSettingsConfiguration,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'dscpConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(dscpConfiguration, (value) => value.toMap()),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableFpga': ?enableFpga,
      'enableIPForwarding': ?enableIPForwarding,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<VirtualMachineNetworkInterfaceIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineNetworkInterfaceIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'primary': ?primary,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryMode: pulumi.decodeOptionalInput(
        map['auxiliaryMode'],
        (value) => value,
      ),
      auxiliarySku: pulumi.decodeOptionalInput(
        map['auxiliarySku'],
        (value) => value,
      ),
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        (value) => value,
      ),
      disableTcpStateTracking: pulumi.decodeOptionalInput(
        map['disableTcpStateTracking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        VirtualMachineNetworkInterfaceDnsSettingsConfiguration.fromMap,
      ),
      dscpConfiguration: pulumi.decodeOptionalObjectInput(
        map['dscpConfiguration'],
        SubResource.fromMap,
      ),
      enableAcceleratedNetworking: pulumi.decodeOptionalInput(
        map['enableAcceleratedNetworking'],
        pulumi.decodeBool,
      ),
      enableFpga: pulumi.decodeOptionalInput(
        map['enableFpga'],
        pulumi.decodeBool,
      ),
      enableIPForwarding: pulumi.decodeOptionalInput(
        map['enableIPForwarding'],
        pulumi.decodeBool,
      ),
      ipConfigurations: pulumi.decodeInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineNetworkInterfaceIPConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        SubResource.fromMap,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
    );
  }
}
