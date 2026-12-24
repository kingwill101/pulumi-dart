// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SecurityProfile resources.
class const SecurityProfileState({
  /// ARN of the Security Profile.
  final pulumi.Input<String?>? arn,

  /// Specifies the description of the Security Profile.
  final pulumi.Input<String?>? description,

  /// Specifies the identifier of the hosting Amazon Connect Instance.
  final pulumi.Input<String?>? instanceId,

  /// Specifies the name of the Security Profile.
  final pulumi.Input<String?>? name,

  /// The organization resource identifier for the security profile.
  final pulumi.Input<String?>? organizationResourceId,

  /// Specifies a list of permissions assigned to the security profile.
  final pulumi.Input<List<String>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The identifier for the Security Profile.
  final pulumi.Input<String?>? securityProfileId,

  /// Tags to apply to the Security Profile. If configured with a provider
  /// `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'instanceId': ?instanceId,
      'name': ?name,
      'organizationResourceId': ?organizationResourceId,
      'permissions': ?permissions,
      'region': ?region,
      'securityProfileId': ?securityProfileId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeOptionalInput(
        map['instanceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationResourceId: pulumi.decodeOptionalInput(
        map['organizationResourceId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityProfileId: pulumi.decodeOptionalInput(
        map['securityProfileId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
