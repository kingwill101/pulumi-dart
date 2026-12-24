// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_infrastructure_targets_result.dart';

/// Result data returned by getZeroTrustAccessInfrastructureTargets.
class const GetZeroTrustAccessInfrastructureTargetsInvokeResult({
  /// Account identifier
  final String? accountId,

  /// Date and time at which the target was created after (inclusive)
  final String? createdAfter,

  /// Date and time at which the target was created before (inclusive)
  final String? createdBefore,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final String? direction,

  /// Hostname of a target
  final String? hostname,

  /// Partial match to the hostname of a target
  final String? hostnameContains,

  /// Filters for targets whose IP addresses look like the specified string.
  /// Supports `*` as a wildcard character
  final String? ipLike,

  /// IPv4 address of the target
  final String? ipV4,

  /// IPv6 address of the target
  final String? ipV6,

  /// Filters for targets that have any of the following IP addresses. Specify
  /// `ips` multiple times in query parameter to build list of candidates.
  final List<String>? ips,

  /// Defines an IPv4 filter range's ending value (inclusive). Requires
  /// `ipv4Start` to be specified as well.
  final String? ipv4End,

  /// Defines an IPv4 filter range's starting value (inclusive). Requires
  /// `ipv4End` to be specified as well.
  final String? ipv4Start,

  /// Defines an IPv6 filter range's ending value (inclusive). Requires
  /// `ipv6Start` to be specified as well.
  final String? ipv6End,

  /// Defines an IPv6 filter range's starting value (inclusive). Requires
  /// `ipv6End` to be specified as well.
  final String? ipv6Start,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Date and time at which the target was modified after (inclusive)
  final String? modifiedAfter,

  /// Date and time at which the target was modified before (inclusive)
  final String? modifiedBefore,

  /// The field to sort by.
  /// Available values: "hostname", "createdAt".
  final String? order,

  /// The items returned by the data source
  final List<GetZeroTrustAccessInfrastructureTargetsResult>? results,

  /// Filter by tag key:value pairs. Multiple `tag` params are AND'd.
  /// Format: `tag=key:value` (e.g., `tag=environment:production`).
  /// Key and value must both be non-empty; `tag=:value` and `tag=key:` return 400.
  final List<String>? tags,

  /// Filters for targets that have any of the following UUIDs. Specify
  /// `targetIds` multiple times in query parameter to build list of
  /// candidates.
  final List<String>? targetIds,

  /// Private virtual network identifier of the target
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAfter': ?createdAfter,
      'createdBefore': ?createdBefore,
      'direction': ?direction,
      'hostname': ?hostname,
      'hostnameContains': ?hostnameContains,
      'ipLike': ?ipLike,
      'ipV4': ?ipV4,
      'ipV6': ?ipV6,
      'ips': ?ips,
      'ipv4End': ?ipv4End,
      'ipv4Start': ?ipv4Start,
      'ipv6End': ?ipv6End,
      'ipv6Start': ?ipv6Start,
      'maxItems': ?maxItems,
      'modifiedAfter': ?modifiedAfter,
      'modifiedBefore': ?modifiedBefore,
      'order': ?order,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustAccessInfrastructureTargetsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'targetIds': ?targetIds,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAfter: pulumi.decodeOptional(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptional(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      hostnameContains: pulumi.decodeOptional(
        map['hostnameContains'],
        pulumi.decodeString,
      ),
      ipLike: pulumi.decodeOptional(map['ipLike'], pulumi.decodeString),
      ipV4: pulumi.decodeOptional(map['ipV4'], pulumi.decodeString),
      ipV6: pulumi.decodeOptional(map['ipV6'], pulumi.decodeString),
      ips: pulumi.decodeOptional(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv4End: pulumi.decodeOptional(map['ipv4End'], pulumi.decodeString),
      ipv4Start: pulumi.decodeOptional(map['ipv4Start'], pulumi.decodeString),
      ipv6End: pulumi.decodeOptional(map['ipv6End'], pulumi.decodeString),
      ipv6Start: pulumi.decodeOptional(map['ipv6Start'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      modifiedAfter: pulumi.decodeOptional(
        map['modifiedAfter'],
        pulumi.decodeString,
      ),
      modifiedBefore: pulumi.decodeOptional(
        map['modifiedBefore'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessInfrastructureTargetsResult.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetIds: pulumi.decodeOptional(
        map['targetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
