// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipam_pool_prefix_allocation_response.dart';

/// AddressSpace contains an array of IP address ranges that can be used by subnets of the virtual network.
class const AddressSpaceResponse({
  /// A list of address blocks reserved for this virtual network in CIDR notation.
  final pulumi.Input<List<String>?>? addressPrefixes,

  /// A list of IPAM Pools allocating IP address prefixes.
  final pulumi.Input<List<IpamPoolPrefixAllocationResponse>?>?
  ipamPoolPrefixAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressPrefixes': ?addressPrefixes,
      'ipamPoolPrefixAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpamPoolPrefixAllocationResponse>,
            List<Map<String, dynamic>>
          >(
            ipamPoolPrefixAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  IpamPoolPrefixAllocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressPrefixes: pulumi.decodeOptionalInput(
        map['addressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipamPoolPrefixAllocations: pulumi.decodeOptionalInput(
        map['ipamPoolPrefixAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          IpamPoolPrefixAllocationResponse.fromMap,
        ),
      ),
    );
  }
}
