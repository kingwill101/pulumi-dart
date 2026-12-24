// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_vpc_ipam_pools_filter.dart';
import 'get_vpc_ipam_pools_ipam_pool.dart';

/// Result data returned by getVpcIpamPools.
class const GetVpcIpamPoolsResult({
  final List<GetVpcIpamPoolsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of IPAM pools and their attributes. See below for details
  final List<GetVpcIpamPoolsIpamPool>? ipamPools,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVpcIpamPoolsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'ipamPools': ?switch (ipamPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVpcIpamPoolsIpamPool,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcIpamPoolsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamPools: pulumi.decodeOptional(
        map['ipamPools'],
        (value) =>
            pulumi.decodeObjectList(value, GetVpcIpamPoolsIpamPool.fromMap),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
