// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_address_pool_response.dart';

/// Represents configuration parameters for the MetalLB load balancer.
class const VmwareMetalLbConfigResponse({
  /// AddressPools is a list of non-overlapping IP pools used by load balancer typed services. All addresses must be routable to load balancer nodes. IngressVIP must be included in the pools.
  required final pulumi.Input<List<VmwareAddressPoolResponse>> addressPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPools':
          pulumi.Input.mapInputValue<
            List<VmwareAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            addressPools,
            (value) =>
                pulumi.Input.encodeList<
                  VmwareAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPools: pulumi.decodeInput(
        map['addressPools'],
        (value) =>
            pulumi.decodeObjectList(value, VmwareAddressPoolResponse.fromMap),
      ),
    );
  }
}
