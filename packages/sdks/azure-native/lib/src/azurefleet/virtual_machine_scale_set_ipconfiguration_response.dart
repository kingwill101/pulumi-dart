// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_machine_scale_set_ipconfiguration_properties_response.dart';

/// Describes a virtual machine scale set network profile's IP configuration.
class const VirtualMachineScaleSetIPConfigurationResponse({
  /// The IP configuration name.
  required final pulumi.Input<String> name,

  /// Describes a virtual machine scale set network profile's IP configuration
  /// properties.
  final pulumi.Input<VirtualMachineScaleSetIPConfigurationPropertiesResponse?>?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineScaleSetIPConfigurationPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        VirtualMachineScaleSetIPConfigurationPropertiesResponse.fromMap,
      ),
    );
  }
}
