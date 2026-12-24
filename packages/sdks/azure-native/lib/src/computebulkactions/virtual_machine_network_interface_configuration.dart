// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_network_interface_configuration_properties.dart';

/// Describes a virtual machine network interface configurations.
class const VirtualMachineNetworkInterfaceConfiguration({
  /// The network interface configuration name.
  required final pulumi.Input<String> name,

  /// Describes a virtual machine network profile's IP configuration.
  final pulumi.Input<VirtualMachineNetworkInterfaceConfigurationProperties?>?
  properties,

  /// Resource tags applied to the networkInterface address created by this NetworkInterfaceConfiguration
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineNetworkInterfaceConfigurationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineNetworkInterfaceConfigurationProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
