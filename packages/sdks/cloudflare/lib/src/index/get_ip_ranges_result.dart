// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIpRanges.
class const GetIpRangesResult({
  /// A digest of the IP data. Useful for determining if the data has changed.
  final String? etag,

  /// List of Cloudflare IPv4 CIDR addresses.
  final List<String>? ipv4Cidrs,

  /// List of Cloudflare IPv6 CIDR addresses.
  final List<String>? ipv6Cidrs,

  /// List IPv4 and IPv6 CIDRs, only populated if `?networks=jdcloud` is used.
  final List<String>? jdcloudCidrs,

  /// Specified as `jdcloud` to list IPs used by JD Cloud data centers.
  final String? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'ipv4Cidrs': ?ipv4Cidrs,
      'ipv6Cidrs': ?ipv6Cidrs,
      'jdcloudCidrs': ?jdcloudCidrs,
      'networks': ?networks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      ipv4Cidrs: pulumi.decodeOptional(
        map['ipv4Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6Cidrs: pulumi.decodeOptional(
        map['ipv6Cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jdcloudCidrs: pulumi.decodeOptional(
        map['jdcloudCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networks: pulumi.decodeOptional(map['networks'], pulumi.decodeString),
    );
  }
}
