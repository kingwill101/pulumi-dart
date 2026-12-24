// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reserved_cache_node_timeouts.dart';

/// {@template pulumi_elasticache_reserved_cache_node_reserved_cache_node_args_doc}
/// The set of arguments for ReservedCacheNode.
/// {@endtemplate}
/// {@macro pulumi_elasticache_reserved_cache_node_reserved_cache_node_args_doc}
class const ReservedCacheNodeArgs({
  /// Number of cache node instances to reserve.
  /// Default value is `1`.
  final pulumi.Input<int?>? cacheNodeCount,

  /// Customer-specified identifier to track this reservation.
  /// If not specified, AWS will assign a random ID.
  final pulumi.Input<String?>? elasticacheReservedCacheNodeId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the reserved cache node offering to purchase.
  /// To determine an `reservedCacheNodesOfferingId`, see the `aws.elasticache.getReservedCacheNodeOffering` data source.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> reservedCacheNodesOfferingId,

  /// Map of tags to assign to the reservation. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ReservedCacheNodeTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNodeCount': ?cacheNodeCount,
      'elasticacheReservedCacheNodeId': ?elasticacheReservedCacheNodeId,
      'region': ?region,
      'reservedCacheNodesOfferingId': reservedCacheNodesOfferingId,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ReservedCacheNodeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNodeCount: pulumi.decodeOptionalInput(
        map['cacheNodeCount'],
        pulumi.decodeInt,
      ),
      elasticacheReservedCacheNodeId: pulumi.decodeOptionalInput(
        map['elasticacheReservedCacheNodeId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedCacheNodesOfferingId: pulumi.decodeInput(
        map['reservedCacheNodesOfferingId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ReservedCacheNodeTimeouts.fromMap,
      ),
    );
  }
}
