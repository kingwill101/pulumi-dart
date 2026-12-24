// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_public_ipv4_pool_pool_address_range.dart';

/// Result data returned by getPublicIpv4Pool.
class const GetPublicIpv4PoolResult({
  /// Description of the pool, if any.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the location from which the address pool is advertised.
  /// * poolAddressRanges` - List of Address Ranges in the Pool; each address range record contains:
  final String? networkBorderGroup,
  final List<GetPublicIpv4PoolPoolAddressRange>? poolAddressRanges,
  final String? poolId,
  final String? region,

  /// Any tags for the address pool.
  final Map<String, String>? tags,

  /// Total number of addresses in the pool.
  final int? totalAddressCount,

  /// Total number of available addresses in the pool.
  final int? totalAvailableAddressCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'networkBorderGroup': ?networkBorderGroup,
      'poolAddressRanges': ?switch (poolAddressRanges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPublicIpv4PoolPoolAddressRange,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'poolId': ?poolId,
      'region': ?region,
      'tags': ?tags,
      'totalAddressCount': ?totalAddressCount,
      'totalAvailableAddressCount': ?totalAvailableAddressCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networkBorderGroup: pulumi.decodeOptional(
        map['networkBorderGroup'],
        pulumi.decodeString,
      ),
      poolAddressRanges: pulumi.decodeOptional(
        map['poolAddressRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPublicIpv4PoolPoolAddressRange.fromMap,
        ),
      ),
      poolId: pulumi.decodeOptional(map['poolId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalAddressCount: pulumi.decodeOptional(
        map['totalAddressCount'],
        pulumi.decodeInt,
      ),
      totalAvailableAddressCount: pulumi.decodeOptional(
        map['totalAvailableAddressCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
