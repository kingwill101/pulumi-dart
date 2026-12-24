// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Indicates the target Virtual Machine ScaleSet properties upon triggering a seamless migration without downtime of the VMs via the ConvertToVirtualMachineScaleSet API.
class const DefaultVirtualMachineScaleSetInfoResponse({
  /// Indicates if the the maximum capacity of the default migrated Virtual Machine Scale Set after its migration will be constrained to a limited number of VMs.
  required final pulumi.Input<bool> constrainedMaximumCapacity,

  /// The default Virtual Machine ScaleSet Uri that the Availability Set will be moved to upon triggering a seamless migration via the ConvertToVirtualMachineScaleSet API.
  required final pulumi.Input<SubResourceResponse>
  defaultVirtualMachineScaleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constrainedMaximumCapacity': constrainedMaximumCapacity,
      'defaultVirtualMachineScaleSet':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            defaultVirtualMachineScaleSet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constrainedMaximumCapacity: pulumi.decodeInput(
        map['constrainedMaximumCapacity'],
        pulumi.decodeBool,
      ),
      defaultVirtualMachineScaleSet: pulumi.decodeObjectInput(
        map['defaultVirtualMachineScaleSet'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
