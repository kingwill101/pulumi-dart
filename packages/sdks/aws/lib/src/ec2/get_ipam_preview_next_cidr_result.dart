// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIpamPreviewNextCidr.
class const GetIpamPreviewNextCidrResult({
  /// Previewed CIDR from the pool.
  final String? cidr,
  final List<String>? disallowedCidrs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? ipamPoolId,
  final int? netmaskLength,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'disallowedCidrs': ?disallowedCidrs,
      'id': ?id,
      'ipamPoolId': ?ipamPoolId,
      'netmaskLength': ?netmaskLength,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeOptional(map['cidr'], pulumi.decodeString),
      disallowedCidrs: pulumi.decodeOptional(
        map['disallowedCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipamPoolId: pulumi.decodeOptional(map['ipamPoolId'], pulumi.decodeString),
      netmaskLength: pulumi.decodeOptional(
        map['netmaskLength'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
