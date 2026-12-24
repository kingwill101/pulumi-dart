// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetblockIPRanges.
class const GetNetblockIPRangesResult({
  /// Retrieve list of all CIDR blocks.
  final List<String>? cidrBlocks,

  /// Retrieve list of the IPv4 CIDR blocks
  final List<String>? cidrBlocksIpv4s,

  /// Retrieve list of the IPv6 CIDR blocks, if available.
  final List<String>? cidrBlocksIpv6s,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? rangeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'cidrBlocksIpv4s': ?cidrBlocksIpv4s,
      'cidrBlocksIpv6s': ?cidrBlocksIpv6s,
      'id': ?id,
      'rangeType': ?rangeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptional(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrBlocksIpv4s: pulumi.decodeOptional(
        map['cidrBlocksIpv4s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrBlocksIpv6s: pulumi.decodeOptional(
        map['cidrBlocksIpv6s'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      rangeType: pulumi.decodeOptional(map['rangeType'], pulumi.decodeString),
    );
  }
}
