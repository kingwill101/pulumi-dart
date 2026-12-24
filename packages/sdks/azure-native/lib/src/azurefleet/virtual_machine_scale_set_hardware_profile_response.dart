// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmsize_properties_response.dart';

/// Specifies the hardware settings for the virtual machine scale set.
class const VirtualMachineScaleSetHardwareProfileResponse({
  /// Specifies the properties for customizing the size of the virtual machine.
  /// Minimum api-version: 2021-11-01. Please follow the instructions in [VM
  /// Customization](https://aka.ms/vmcustomization) for more details.
  final pulumi.Input<VMSizePropertiesResponse?>? vmSizeProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vmSizeProperties':
          ?pulumi.Input.mapOptionalInputValue<
            VMSizePropertiesResponse,
            Map<String, dynamic>
          >(vmSizeProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vmSizeProperties: pulumi.decodeOptionalObjectInput(
        map['vmSizeProperties'],
        VMSizePropertiesResponse.fromMap,
      ),
    );
  }
}
