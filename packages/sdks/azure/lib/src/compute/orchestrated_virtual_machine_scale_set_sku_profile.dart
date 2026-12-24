// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'orchestrated_virtual_machine_scale_set_sku_profile_virtual_machine_size.dart';

class const OrchestratedVirtualMachineScaleSetSkuProfile({
  /// Specifies the allocation strategy for the virtual machine scale set based on which the VMs will be allocated. Possible values are `LowestPrice`, `Prioritized`, and `CapacityOptimized`.
  required final pulumi.Input<String> allocationStrategy,

  /// One or more `virtualMachineSize` blocks as defined below.
  ///
  /// &gt; **Note:** When `allocationStrategy` is set to `Prioritized`, you must use the `virtualMachineSize` block to specify rank values.
  final pulumi.Input<
    List<OrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize>?
  >?
  virtualMachineSizes,
  final pulumi.Input<List<String>?>? vmSizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': allocationStrategy,
      'virtualMachineSizes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize
            >,
            List<Map<String, dynamic>>
          >(
            virtualMachineSizes,
            (value) =>
                pulumi.Input.encodeList<
                  OrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vmSizes': ?vmSizes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      virtualMachineSizes: pulumi.decodeOptionalInput(
        map['virtualMachineSizes'],
        (value) => pulumi.decodeObjectList(
          value,
          OrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize
              .fromMap,
        ),
      ),
      vmSizes: pulumi.decodeOptionalInput(
        map['vmSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
