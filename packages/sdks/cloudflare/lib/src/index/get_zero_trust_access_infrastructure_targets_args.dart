// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_infrastructure_targets_get_zero_trust_access_infrastructure_targets_args_doc}
/// Arguments for getZeroTrustAccessInfrastructureTargets.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_infrastructure_targets_get_zero_trust_access_infrastructure_targets_args_doc}
class const GetZeroTrustAccessInfrastructureTargetsArgs({
  /// Account identifier
  final pulumi.Input<String?>? accountId,

  /// Date and time at which the target was created after (inclusive)
  final pulumi.Input<String?>? createdAfter,

  /// Date and time at which the target was created before (inclusive)
  final pulumi.Input<String?>? createdBefore,

  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Hostname of a target
  final pulumi.Input<String?>? hostname,

  /// Partial match to the hostname of a target
  final pulumi.Input<String?>? hostnameContains,

  /// Filters for targets whose IP addresses look like the specified string.
  /// Supports `*` as a wildcard character
  final pulumi.Input<String?>? ipLike,

  /// IPv4 address of the target
  final pulumi.Input<String?>? ipV4,

  /// IPv6 address of the target
  final pulumi.Input<String?>? ipV6,

  /// Filters for targets that have any of the following IP addresses. Specify
  /// `ips` multiple times in query parameter to build list of candidates.
  final pulumi.Input<List<String>?>? ips,

  /// Defines an IPv4 filter range's ending value (inclusive). Requires
  /// `ipv4Start` to be specified as well.
  final pulumi.Input<String?>? ipv4End,

  /// Defines an IPv4 filter range's starting value (inclusive). Requires
  /// `ipv4End` to be specified as well.
  final pulumi.Input<String?>? ipv4Start,

  /// Defines an IPv6 filter range's ending value (inclusive). Requires
  /// `ipv6Start` to be specified as well.
  final pulumi.Input<String?>? ipv6End,

  /// Defines an IPv6 filter range's starting value (inclusive). Requires
  /// `ipv6End` to be specified as well.
  final pulumi.Input<String?>? ipv6Start,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Date and time at which the target was modified after (inclusive)
  final pulumi.Input<String?>? modifiedAfter,

  /// Date and time at which the target was modified before (inclusive)
  final pulumi.Input<String?>? modifiedBefore,

  /// The field to sort by.
  /// Available values: "hostname", "createdAt".
  final pulumi.Input<String?>? order,

  /// Filter by tag key:value pairs. Multiple `tag` params are AND'd.
  /// Format: `tag=key:value` (e.g., `tag=environment:production`).
  /// Key and value must both be non-empty; `tag=:value` and `tag=key:` return 400.
  final pulumi.Input<List<String>?>? tags,

  /// Filters for targets that have any of the following UUIDs. Specify
  /// `targetIds` multiple times in query parameter to build list of
  /// candidates.
  final pulumi.Input<List<String>?>? targetIds,

  /// Private virtual network identifier of the target
  final pulumi.Input<String?>? virtualNetworkId,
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
      'tags': ?tags,
      'targetIds': ?targetIds,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAfter: pulumi.decodeOptionalInput(
        map['createdAfter'],
        pulumi.decodeString,
      ),
      createdBefore: pulumi.decodeOptionalInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hostnameContains: pulumi.decodeOptionalInput(
        map['hostnameContains'],
        pulumi.decodeString,
      ),
      ipLike: pulumi.decodeOptionalInput(map['ipLike'], pulumi.decodeString),
      ipV4: pulumi.decodeOptionalInput(map['ipV4'], pulumi.decodeString),
      ipV6: pulumi.decodeOptionalInput(map['ipV6'], pulumi.decodeString),
      ips: pulumi.decodeOptionalInput(
        map['ips'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv4End: pulumi.decodeOptionalInput(map['ipv4End'], pulumi.decodeString),
      ipv4Start: pulumi.decodeOptionalInput(
        map['ipv4Start'],
        pulumi.decodeString,
      ),
      ipv6End: pulumi.decodeOptionalInput(map['ipv6End'], pulumi.decodeString),
      ipv6Start: pulumi.decodeOptionalInput(
        map['ipv6Start'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      modifiedAfter: pulumi.decodeOptionalInput(
        map['modifiedAfter'],
        pulumi.decodeString,
      ),
      modifiedBefore: pulumi.decodeOptionalInput(
        map['modifiedBefore'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetIds: pulumi.decodeOptionalInput(
        map['targetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
