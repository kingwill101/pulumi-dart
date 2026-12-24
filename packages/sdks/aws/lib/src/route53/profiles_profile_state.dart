// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'profiles_profile_timeouts.dart';

/// Input properties used for looking up and filtering ProfilesProfile resources.
class const ProfilesProfileState({
  /// ARN of the Profile.
  final pulumi.Input<String?>? arn,

  /// Name of the Profile.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Share status of the Profile.
  final pulumi.Input<String?>? shareStatus,

  /// Status of the Profile.
  final pulumi.Input<String?>? status,

  /// Status message of the Profile.
  final pulumi.Input<String?>? statusMessage,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ProfilesProfileTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'shareStatus': ?shareStatus,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ProfilesProfileTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      shareStatus: pulumi.decodeOptionalInput(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ProfilesProfileTimeouts.fromMap,
      ),
    );
  }
}
