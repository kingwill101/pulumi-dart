// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_properties_response_network_interfaces.dart';

/// NetworkProfile - describes the network configuration the virtual machine
class const VirtualMachinePropertiesResponseNetworkProfile({
  /// NetworkInterfaces - list of network interfaces to be attached to the virtual machine
  final pulumi.Input<List<VirtualMachinePropertiesResponseNetworkInterfaces>?>?
  networkInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualMachinePropertiesResponseNetworkInterfaces>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualMachinePropertiesResponseNetworkInterfaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualMachinePropertiesResponseNetworkInterfaces.fromMap,
        ),
      ),
    );
  }
}
