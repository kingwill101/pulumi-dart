// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_virtual_machine_scale_set_info_response.dart';
import 'sub_resource_response.dart';

/// Describes the Availability Set properties related to migration to Flexible Virtual Machine Scale Set.
class const VirtualMachineScaleSetMigrationInfoResponse({
  /// Indicates the target Virtual Machine ScaleSet properties upon triggering a seamless migration without downtime of the VMs via the ConvertToVirtualMachineScaleSet API.
  required final pulumi.Input<DefaultVirtualMachineScaleSetInfoResponse>
  defaultVirtualMachineScaleSetInfo,

  /// Specifies the Virtual Machine Scale Set that the Availability Set is migrated to.
  required final pulumi.Input<SubResourceResponse>
  migrateToVirtualMachineScaleSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultVirtualMachineScaleSetInfo':
          pulumi.Input.mapInputValue<
            DefaultVirtualMachineScaleSetInfoResponse,
            Map<String, dynamic>
          >(defaultVirtualMachineScaleSetInfo, (value) => value.toMap()),
      'migrateToVirtualMachineScaleSet':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            migrateToVirtualMachineScaleSet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultVirtualMachineScaleSetInfo: pulumi.decodeObjectInput(
        map['defaultVirtualMachineScaleSetInfo'],
        DefaultVirtualMachineScaleSetInfoResponse.fromMap,
      ),
      migrateToVirtualMachineScaleSet: pulumi.decodeObjectInput(
        map['migrateToVirtualMachineScaleSet'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
