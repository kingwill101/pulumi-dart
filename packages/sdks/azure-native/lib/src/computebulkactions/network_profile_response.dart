// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_reference_response.dart';
import 'virtual_machine_network_interface_configuration_response.dart';

/// Specifies the network interfaces or the networking configuration of the virtual machine.
class const NetworkProfileResponse({
  /// specifies the Microsoft.Network API version used when creating networking resources in the Network Interface Configurations
  final pulumi.Input<String?>? networkApiVersion,

  /// Specifies the networking configurations that will be used to create the virtual machine networking resources.
  final pulumi.Input<
    List<VirtualMachineNetworkInterfaceConfigurationResponse>?
  >?
  networkInterfaceConfigurations,

  /// Specifies the list of resource Ids for the network interfaces associated with the virtual machine.
  final pulumi.Input<List<NetworkInterfaceReferenceResponse>?>?
  networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkApiVersion': ?networkApiVersion,
      'networkInterfaceConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachineNetworkInterfaceConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachineNetworkInterfaceConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInterfaceReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInterfaceReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkApiVersion: pulumi.decodeOptionalInput(
        map['networkApiVersion'],
        pulumi.decodeString,
      ),
      networkInterfaceConfigurations: pulumi.decodeOptionalInput(
        map['networkInterfaceConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachineNetworkInterfaceConfigurationResponse.fromMap,
        ),
      ),
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInterfaceReferenceResponse.fromMap,
        ),
      ),
    );
  }
}
