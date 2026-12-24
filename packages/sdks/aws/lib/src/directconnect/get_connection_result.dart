// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connection_rate_limiter_status.dart';

/// Result data returned by getConnection.
class const GetConnectionResult({
  /// ARN of the connection.
  final String? arn,

  /// Direct Connect endpoint on which the physical connection terminates.
  final String? awsDevice,

  /// Bandwidth of the connection.
  final String? bandwidth,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// AWS Direct Connect location where the connection is located.
  final String? location,
  final String? name,

  /// ID of the AWS account that owns the connection.
  final String? ownerAccountId,

  /// The name of the AWS Direct Connect service provider associated with the connection.
  final String? partnerName,

  /// The total number of inbound IPv4 route prefixes that can be allocated across the virtual interfaces on the connection.
  final int? prefixPoolSizeIpv4,

  /// The total number of inbound IPv6 route prefixes that can be allocated across the virtual interfaces on the connection.
  final int? prefixPoolSizeIpv6,

  /// The number of inbound IPv4 route prefixes in the connection prefix pool not yet allocated to a virtual interface.
  final int? prefixPoolUnallocatedCountIpv4,

  /// The number of inbound IPv6 route prefixes in the connection prefix pool not yet allocated to a virtual interface.
  final int? prefixPoolUnallocatedCountIpv6,

  /// Name of the service provider associated with the connection.
  final String? providerName,

  /// Rate limiter status for the connection. See `rateLimiterStatus` Block below.
  final List<GetConnectionRateLimiterStatus>? rateLimiterStatuses,
  final String? region,

  /// State of the connection.
  final String? state,

  /// Map of tags for the resource.
  final Map<String, String>? tags,

  /// The VLAN ID.
  final int? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsDevice': ?awsDevice,
      'bandwidth': ?bandwidth,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'partnerName': ?partnerName,
      'prefixPoolSizeIpv4': ?prefixPoolSizeIpv4,
      'prefixPoolSizeIpv6': ?prefixPoolSizeIpv6,
      'prefixPoolUnallocatedCountIpv4': ?prefixPoolUnallocatedCountIpv4,
      'prefixPoolUnallocatedCountIpv6': ?prefixPoolUnallocatedCountIpv6,
      'providerName': ?providerName,
      'rateLimiterStatuses': ?switch (rateLimiterStatuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConnectionRateLimiterStatus,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsDevice: pulumi.decodeOptional(map['awsDevice'], pulumi.decodeString),
      bandwidth: pulumi.decodeOptional(map['bandwidth'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptional(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeOptional(
        map['partnerName'],
        pulumi.decodeString,
      ),
      prefixPoolSizeIpv4: pulumi.decodeOptional(
        map['prefixPoolSizeIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolSizeIpv6: pulumi.decodeOptional(
        map['prefixPoolSizeIpv6'],
        pulumi.decodeInt,
      ),
      prefixPoolUnallocatedCountIpv4: pulumi.decodeOptional(
        map['prefixPoolUnallocatedCountIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolUnallocatedCountIpv6: pulumi.decodeOptional(
        map['prefixPoolUnallocatedCountIpv6'],
        pulumi.decodeInt,
      ),
      providerName: pulumi.decodeOptional(
        map['providerName'],
        pulumi.decodeString,
      ),
      rateLimiterStatuses: pulumi.decodeOptional(
        map['rateLimiterStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConnectionRateLimiterStatus.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
