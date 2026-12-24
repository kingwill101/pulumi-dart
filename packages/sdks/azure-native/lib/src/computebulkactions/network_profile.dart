// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_reference.dart';
import 'virtual_machine_network_interface_configuration.dart';

/// Specifies the network interfaces or the networking configuration of the virtual machine.
class const NetworkProfile({
  /// specifies the Microsoft.Network API version used when creating networking resources in the Network Interface Configurations
  final pulumi.Input<dynamic>? networkApiVersion,

  /// Specifies the networking configurations that will be used to create the virtual machine networking resources.
  final pulumi.Input<List<VirtualMachineNetworkInterfaceConfiguration>?>?
  networkInterfaceConfigurations,

  /// Specifies the list of resource Ids for the network interfaces associated with the virtual machine.
  final pulumi.Input<List<NetworkInterfaceReference>?>? networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkApiVersion': ?networkApiVersion,
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineNetworkInterfaceConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineNetworkInterfaceConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceReference>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkApiVersion: pulumi.decodeOptionalInput(
        map['networkApiVersion'],
        (value) => value,
      ),
      networkInterfaceConfigurations: pulumi.decodeOptionalInput(
        map['networkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineNetworkInterfaceConfiguration.fromMap,
        ),
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkInterfaceReference.fromMap),
      ),
    );
  }
}
