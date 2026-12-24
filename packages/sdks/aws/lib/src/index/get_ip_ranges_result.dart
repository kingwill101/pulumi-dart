// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIpRanges.
class const GetIpRangesResult({
  /// Lexically ordered list of CIDR blocks.
  final List<String>? cidrBlocks,

  /// Publication time of the IP ranges (e.g., `2016-08-03-23-46-05`).
  final String? createDate,
  final String? id,

  /// Lexically ordered list of IPv6 CIDR blocks.
  final List<String>? ipv6CidrBlocks,
  final List<String>? regions,
  final List<String>? services,

  /// Publication time of the IP ranges, in Unix epoch time format
  /// (e.g., `1470267965`).
  final int? syncToken,
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'createDate': ?createDate,
      'id': ?id,
      'ipv6CidrBlocks': ?ipv6CidrBlocks,
      'regions': ?regions,
      'services': ?services,
      'syncToken': ?syncToken,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptional(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createDate: pulumi.decodeOptional(map['createDate'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv6CidrBlocks: pulumi.decodeOptional(
        map['ipv6CidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      regions: pulumi.decodeOptional(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeOptional(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      syncToken: pulumi.decodeOptional(map['syncToken'], pulumi.decodeInt),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}
