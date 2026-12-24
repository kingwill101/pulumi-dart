// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Profile resources.
class const ProfileState({
  /// Whether or not a custom role session name is accepted.
  final pulumi.Input<bool?>? acceptRoleSessionName,

  /// ARN of the Profile
  final pulumi.Input<String?>? arn,

  /// The number of seconds the vended session credentials are valid for. Defaults to 3600.
  final pulumi.Input<int?>? durationSeconds,

  /// Whether or not the Profile is enabled.
  final pulumi.Input<bool?>? enabled,

  /// A list of managed policy ARNs that apply to the vended session credentials.
  final pulumi.Input<List<String>?>? managedPolicyArns,

  /// The name of the Profile.
  final pulumi.Input<String?>? name,

  /// Specifies whether instance properties are required in [CreateSession](https://docs.aws.amazon.com/rolesanywhere/latest/APIReference/API_CreateSession.html) requests with this profile.
  final pulumi.Input<bool?>? requireInstanceProperties,

  /// A list of IAM roles that this profile can assume
  final pulumi.Input<List<String>?>? roleArns,

  /// A session policy that applies to the trust boundary of the vended session credentials.
  final pulumi.Input<String?>? sessionPolicy,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptRoleSessionName': ?acceptRoleSessionName,
      'arn': ?arn,
      'durationSeconds': ?durationSeconds,
      'enabled': ?enabled,
      'managedPolicyArns': ?managedPolicyArns,
      'name': ?name,
      'requireInstanceProperties': ?requireInstanceProperties,
      'roleArns': ?roleArns,
      'sessionPolicy': ?sessionPolicy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptRoleSessionName: pulumi.decodeOptionalInput(
        map['acceptRoleSessionName'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      managedPolicyArns: pulumi.decodeOptionalInput(
        map['managedPolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      requireInstanceProperties: pulumi.decodeOptionalInput(
        map['requireInstanceProperties'],
        pulumi.decodeBool,
      ),
      roleArns: pulumi.decodeOptionalInput(
        map['roleArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionPolicy: pulumi.decodeOptionalInput(
        map['sessionPolicy'],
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
