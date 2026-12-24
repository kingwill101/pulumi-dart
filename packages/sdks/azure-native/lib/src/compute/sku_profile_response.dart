// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_profile_vmsize_response.dart';

/// Specifies the sku profile for the virtual machine scale set. With this property the customer is able to specify a list of VM sizes and an allocation strategy.
class const SkuProfileResponse({
  /// Specifies the allocation strategy for the virtual machine scale set based on which the VMs will be allocated.
  final pulumi.Input<String?>? allocationStrategy,

  /// Specifies the VM sizes for the virtual machine scale set.
  final pulumi.Input<List<SkuProfileVMSizeResponse>?>? vmSizes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'vmSizes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuProfileVMSizeResponse>,
            List<Map<String, dynamic>>
          >(
            vmSizes,
            (value) =>
                pulumi.Input.encodeList<
                  SkuProfileVMSizeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      vmSizes: pulumi.decodeOptionalInput(
        map['vmSizes'],
        (value) =>
            pulumi.decodeObjectList(value, SkuProfileVMSizeResponse.fromMap),
      ),
    );
  }
}
