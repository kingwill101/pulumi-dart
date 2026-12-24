// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering V2System resources.
class const V2SystemState({
  /// ARN of the system.
  final pulumi.Input<String?>? arn,

  /// Description of the system.
  final pulumi.Input<String?>? description,

  /// KMS key ARN.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the system. Changing this value requires creating a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// AWS Organizations identifier for the system.
  final pulumi.Input<String?>? organizationId,

  /// Organizational unit (OU) identifier for the system.
  final pulumi.Input<String?>? ouId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether cross-account sharing is enabled for this system.
  final pulumi.Input<bool?>? sharingEnabled,

  /// System ID for cross-account use without exposing account structure.
  final pulumi.Input<String?>? systemId,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'organizationId': ?organizationId,
      'ouId': ?ouId,
      'region': ?region,
      'sharingEnabled': ?sharingEnabled,
      'systemId': ?systemId,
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
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      ouId: pulumi.decodeOptionalInput(map['ouId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharingEnabled: pulumi.decodeOptionalInput(
        map['sharingEnabled'],
        pulumi.decodeBool,
      ),
      systemId: pulumi.decodeOptionalInput(
        map['systemId'],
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
