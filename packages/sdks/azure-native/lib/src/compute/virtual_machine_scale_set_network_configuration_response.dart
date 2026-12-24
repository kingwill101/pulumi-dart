// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';
import 'virtual_machine_scale_set_ipconfiguration_response.dart';
import 'virtual_machine_scale_set_network_configuration_dns_settings_response.dart';

/// Describes a virtual machine scale set network profile's network configurations.
class const VirtualMachineScaleSetNetworkConfigurationResponse({
  /// Specifies whether the Auxiliary mode is enabled for the Network Interface resource.
  final pulumi.Input<String?>? auxiliaryMode,

  /// Specifies whether the Auxiliary sku is enabled for the Network Interface resource.
  final pulumi.Input<String?>? auxiliarySku,

  /// Specify what happens to the network interface when the VM is deleted
  final pulumi.Input<String?>? deleteOption,

  /// Specifies whether the network interface is disabled for tcp state tracking.
  final pulumi.Input<bool?>? disableTcpStateTracking,

  /// The dns settings to be applied on the network interfaces.
  final pulumi.Input<
    VirtualMachineScaleSetNetworkConfigurationDnsSettingsResponse?
  >?
  dnsSettings,

  /// Specifies whether the network interface is accelerated networking-enabled.
  final pulumi.Input<bool?>? enableAcceleratedNetworking,

  /// Specifies whether the network interface is FPGA networking-enabled.
  final pulumi.Input<bool?>? enableFpga,

  /// Whether IP forwarding enabled on this NIC.
  final pulumi.Input<bool?>? enableIPForwarding,

  /// Specifies the IP configurations of the network interface.
  required final pulumi.Input<
    List<VirtualMachineScaleSetIPConfigurationResponse>
  >
  ipConfigurations,

  /// The network configuration name.
  required final pulumi.Input<String> name,

  /// The network security group.
  final pulumi.Input<SubResourceResponse?>? networkSecurityGroup,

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
            VirtualMachineScaleSetNetworkConfigurationDnsSettingsResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'enableAcceleratedNetworking': ?enableAcceleratedNetworking,
      'enableFpga': ?enableFpga,
      'enableIPForwarding': ?enableIPForwarding,
      'ipConfigurations':
          pulumi.Input.mapInputValue<
            List<VirtualMachineScaleSetIPConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineScaleSetIPConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'networkSecurityGroup':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(networkSecurityGroup, (value) => value.toMap()),
      'primary': ?primary,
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
      deleteOption: pulumi.decodeOptionalInput(
        map['deleteOption'],
        pulumi.decodeString,
      ),
      disableTcpStateTracking: pulumi.decodeOptionalInput(
        map['disableTcpStateTracking'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        VirtualMachineScaleSetNetworkConfigurationDnsSettingsResponse.fromMap,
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
          VirtualMachineScaleSetIPConfigurationResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeOptionalObjectInput(
        map['networkSecurityGroup'],
        SubResourceResponse.fromMap,
      ),
      primary: pulumi.decodeOptionalInput(map['primary'], pulumi.decodeBool),
    );
  }
}
