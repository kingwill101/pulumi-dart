// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_network_interface_configuration_properties_response.dart';

/// Describes a virtual machine network interface configurations.
class const VirtualMachineNetworkInterfaceConfigurationResponse({
  /// The network interface configuration name.
  required final pulumi.Input<String> name,

  /// Describes a virtual machine network profile's IP configuration.
  final pulumi.Input<
    VirtualMachineNetworkInterfaceConfigurationPropertiesResponse?
  >?
  properties,

  /// Resource tags applied to the networkInterface address created by this NetworkInterfaceConfiguration
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineNetworkInterfaceConfigurationPropertiesResponse,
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
        VirtualMachineNetworkInterfaceConfigurationPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
