// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_pool_cidrs_filter.dart';
import 'get_vpc_ipam_pool_cidrs_ipam_pool_cidr.dart';

/// Result data returned by getVpcIpamPoolCidrs.
class const GetVpcIpamPoolCidrsResult({
  final List<GetVpcIpamPoolCidrsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// CIDRs provisioned into the IPAM pool, described below.
  final List<GetVpcIpamPoolCidrsIpamPoolCidr>? ipamPoolCidrs,
  final String? ipamPoolId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpamPoolCidrsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipamPoolCidrs': ?switch (ipamPoolCidrs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpamPoolCidrsIpamPoolCidr,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'ipamPoolId': ?ipamPoolId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcIpamPoolCidrsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamPoolCidrs: pulumi.decodeOptional(
        map['ipamPoolCidrs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVpcIpamPoolCidrsIpamPoolCidr.fromMap,
        ),
      ),
      ipamPoolId: pulumi.decodeOptional(map['ipamPoolId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
