// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSecurityProfile.
class const GetSecurityProfileResult({
  /// ARN of the Security Profile.
  final String? arn,

  /// Description of the Security Profile.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceId,
  final String? name,

  /// The organization resource identifier for the security profile.
  final String? organizationResourceId,

  /// List of permissions assigned to the security profile.
  final List<String>? permissions,
  final String? region,
  final String? securityProfileId,

  /// Map of tags to assign to the Security Profile.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'instanceId': ?instanceId,
      'name': ?name,
      'organizationResourceId': ?organizationResourceId,
      'permissions': ?permissions,
      'region': ?region,
      'securityProfileId': ?securityProfileId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceId: pulumi.decodeOptional(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationResourceId: pulumi.decodeOptional(
        map['organizationResourceId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityProfileId: pulumi.decodeOptional(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
