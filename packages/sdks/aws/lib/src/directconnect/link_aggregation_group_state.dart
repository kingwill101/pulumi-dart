// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'link_aggregation_group_rate_limiter_status.dart';

/// Input properties used for looking up and filtering LinkAggregationGroup resources.
class const LinkAggregationGroupState({
  /// The ARN of the LAG.
  final pulumi.Input<String?>? arn,

  /// The ID of an existing dedicated connection to migrate to the LAG.
  final pulumi.Input<String?>? connectionId,

  /// The bandwidth of the individual dedicated connections bundled by the LAG. Valid values: 1Gbps, 10Gbps, 100Gbps, and 400Gbps. Case sensitive. Refer to the AWS Direct Connection supported bandwidths for [Dedicated Connections](https://docs.aws.amazon.com/directconnect/latest/UserGuide/dedicated_connection.html).
  final pulumi.Input<String?>? connectionsBandwidth,

  /// A boolean that indicates all connections associated with the LAG should be deleted so that the LAG can be destroyed without error. These objects are *not* recoverable.
  final pulumi.Input<bool?>? forceDestroy,

  /// Indicates whether the LAG supports a secondary BGP peer in the same address family (IPv4/IPv6).
  final pulumi.Input<String?>? hasLogicalRedundancy,

  /// Indicates whether jumbo frames (9001 MTU) are supported.
  final pulumi.Input<bool?>? jumboFrameCapable,

  /// The AWS Direct Connect location in which the LAG should be allocated. See [DescribeLocations](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_DescribeLocations.html) for the list of AWS Direct Connect locations. Use `locationCode`.
  final pulumi.Input<String?>? location,

  /// The name of the LAG.
  final pulumi.Input<String?>? name,

  /// The ID of the AWS account that owns the LAG.
  final pulumi.Input<String?>? ownerAccountId,

  /// The name of the service provider associated with the LAG.
  final pulumi.Input<String?>? providerName,

  /// Rate limiter status for the LAG. See `rateLimiterStatus` Block below.
  final pulumi.Input<List<LinkAggregationGroupRateLimiterStatus>?>?
  rateLimiterStatuses,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionId': ?connectionId,
      'connectionsBandwidth': ?connectionsBandwidth,
      'forceDestroy': ?forceDestroy,
      'hasLogicalRedundancy': ?hasLogicalRedundancy,
      'jumboFrameCapable': ?jumboFrameCapable,
      'location': ?location,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'providerName': ?providerName,
      'rateLimiterStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinkAggregationGroupRateLimiterStatus>,
            List<Map<String, dynamic>>
          >(
            rateLimiterStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  LinkAggregationGroupRateLimiterStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectionsBandwidth: pulumi.decodeOptionalInput(
        map['connectionsBandwidth'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      hasLogicalRedundancy: pulumi.decodeOptionalInput(
        map['hasLogicalRedundancy'],
        pulumi.decodeString,
      ),
      jumboFrameCapable: pulumi.decodeOptionalInput(
        map['jumboFrameCapable'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      rateLimiterStatuses: pulumi.decodeOptionalInput(
        map['rateLimiterStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          LinkAggregationGroupRateLimiterStatus.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
