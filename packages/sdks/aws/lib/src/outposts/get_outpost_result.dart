// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOutpost.
class const GetOutpostResult({
  final String? arn,

  /// Availability Zone name.
  final String? availabilityZone,

  /// Availability Zone identifier.
  final String? availabilityZoneId,

  /// Description of the Outpost.
  final String? description,
  final String? id,

  /// Life cycle status.
  final String? lifecycleStatus,
  final String? name,
  final String? ownerId,
  final String? region,

  /// ARN of the site.
  final String? siteArn,

  /// ID of the site.
  final String? siteId,

  /// Hardware type.
  final String? supportedHardwareType,

  /// Outpost tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'description': ?description,
      'id': ?id,
      'lifecycleStatus': ?lifecycleStatus,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'siteArn': ?siteArn,
      'siteId': ?siteId,
      'supportedHardwareType': ?supportedHardwareType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleStatus: pulumi.decodeOptional(
        map['lifecycleStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      siteArn: pulumi.decodeOptional(map['siteArn'], pulumi.decodeString),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      supportedHardwareType: pulumi.decodeOptional(
        map['supportedHardwareType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
