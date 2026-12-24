// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reserved_cache_node_recurring_charge.dart';
import 'reserved_cache_node_timeouts.dart';

/// Input properties used for looking up and filtering ReservedCacheNode resources.
class const ReservedCacheNodeState({
  /// ARN for the reserved cache node.
  final pulumi.Input<String?>? arn,

  /// Number of cache node instances to reserve.
  /// Default value is `1`.
  final pulumi.Input<int?>? cacheNodeCount,

  /// Node type for the reserved cache nodes.
  final pulumi.Input<String?>? cacheNodeType,

  /// Duration of the reservation as an RFC3339 duration.
  final pulumi.Input<String?>? duration,

  /// Customer-specified identifier to track this reservation.
  /// If not specified, AWS will assign a random ID.
  final pulumi.Input<String?>? elasticacheReservedCacheNodeId,

  /// Fixed price charged for this reserved cache node.
  final pulumi.Input<double?>? fixedPrice,

  /// Offering type of this reserved cache node.
  final pulumi.Input<String?>? offeringType,

  /// Engine type for the reserved cache node.
  final pulumi.Input<String?>? productDescription,

  /// Recurring price charged to run this reserved cache node.
  final pulumi.Input<List<ReservedCacheNodeRecurringCharge>?>? recurringCharges,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the reserved cache node offering to purchase.
  /// To determine an `reservedCacheNodesOfferingId`, see the `aws.elasticache.getReservedCacheNodeOffering` data source.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? reservedCacheNodesOfferingId,

  /// Time the reservation started.
  final pulumi.Input<String?>? startTime,

  /// State of the reserved cache node.
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the reservation. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ReservedCacheNodeTimeouts?>? timeouts,

  /// Hourly price charged for this reserved cache node.
  final pulumi.Input<double?>? usagePrice,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cacheNodeCount': ?cacheNodeCount,
      'cacheNodeType': ?cacheNodeType,
      'duration': ?duration,
      'elasticacheReservedCacheNodeId': ?elasticacheReservedCacheNodeId,
      'fixedPrice': ?fixedPrice,
      'offeringType': ?offeringType,
      'productDescription': ?productDescription,
      'recurringCharges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservedCacheNodeRecurringCharge>,
            List<Map<String, dynamic>>
          >(
            recurringCharges,
            (value) =>
                pulumi.Input.encodeList<
                  ReservedCacheNodeRecurringCharge,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'reservedCacheNodesOfferingId': ?reservedCacheNodesOfferingId,
      'startTime': ?startTime,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ReservedCacheNodeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'usagePrice': ?usagePrice,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cacheNodeCount: pulumi.decodeOptionalInput(
        map['cacheNodeCount'],
        pulumi.decodeInt,
      ),
      cacheNodeType: pulumi.decodeOptionalInput(
        map['cacheNodeType'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      elasticacheReservedCacheNodeId: pulumi.decodeOptionalInput(
        map['elasticacheReservedCacheNodeId'],
        pulumi.decodeString,
      ),
      fixedPrice: pulumi.decodeOptionalInput(
        map['fixedPrice'],
        pulumi.decodeNumber,
      ),
      offeringType: pulumi.decodeOptionalInput(
        map['offeringType'],
        pulumi.decodeString,
      ),
      productDescription: pulumi.decodeOptionalInput(
        map['productDescription'],
        pulumi.decodeString,
      ),
      recurringCharges: pulumi.decodeOptionalInput(
        map['recurringCharges'],
        (value) => pulumi.decodeObjectList(
          value,
          ReservedCacheNodeRecurringCharge.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservedCacheNodesOfferingId: pulumi.decodeOptionalInput(
        map['reservedCacheNodesOfferingId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ReservedCacheNodeTimeouts.fromMap,
      ),
      usagePrice: pulumi.decodeOptionalInput(
        map['usagePrice'],
        pulumi.decodeNumber,
      ),
    );
  }
}
