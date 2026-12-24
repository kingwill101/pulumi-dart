// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_extension_properties_response.dart';

/// Defines a virtual machine extension.
class const VirtualMachineExtensionResponse({
  /// The name of the virtual machine extension.
  required final pulumi.Input<String> name,

  /// Properties of the virtual machine extension.
  required final pulumi.Input<VirtualMachineExtensionPropertiesResponse>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            VirtualMachineExtensionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        VirtualMachineExtensionPropertiesResponse.fromMap,
      ),
    );
  }
}
