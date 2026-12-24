// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOutposts.
class const GetOutpostsResult({
  /// Set of ARNs.
  final List<String>? arns,
  final String? availabilityZone,
  final String? availabilityZoneId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of identifiers.
  final List<String>? ids,
  final String? ownerId,
  final String? region,
  final String? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'id': ?id,
      'ids': ?ids,
      'ownerId': ?ownerId,
      'region': ?region,
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
    );
  }
}
