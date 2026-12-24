// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_orchestrated_virtual_machine_scale_set_sku_profile_virtual_machine_size.dart';

class const GetOrchestratedVirtualMachineScaleSetSkuProfile({
  /// The allocation strategy used by this Orchestrated Virtual Machine Scale Set.
  required final pulumi.Input<String> allocationStrategy,

  /// A list of `virtualMachineSize` blocks as defined below.
  required final pulumi.Input<
    List<GetOrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize>
  >
  virtualMachineSizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': allocationStrategy,
      'virtualMachineSizes':
          pulumi.Input.mapInputValue<
            List<
              GetOrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize
            >,
            List<Map<String, dynamic>>
          >(
            virtualMachineSizes,
            (value) =>
                pulumi.Input.encodeList<
                  GetOrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      virtualMachineSizes: pulumi.decodeInput(
        map['virtualMachineSizes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize
              .fromMap,
        ),
      ),
    );
  }
}
