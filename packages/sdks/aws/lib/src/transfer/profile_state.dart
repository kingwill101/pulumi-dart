// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Profile resources.
class const ProfileState({
  /// ARN of the profile.
  final pulumi.Input<String?>? arn,

  /// AS2 name as defined in RFC 4130. For inbound transfers this is the AS2 From Header for the AS2 messages sent from the partner. For outbound messages this is the AS2 To Header for the AS2 messages sent to the partner. This ID cannot include spaces.
  final pulumi.Input<String?>? as2Id,

  /// List of certificate IDs from the imported certificate operation.
  final pulumi.Input<List<String>?>? certificateIds,

  /// Unique identifier for the AS2 profile.
  final pulumi.Input<String?>? profileId,

  /// Profile type. Valid values are `LOCAL` or `PARTNER`.
  final pulumi.Input<String?>? profileType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'as2Id': ?as2Id,
      'certificateIds': ?certificateIds,
      'profileId': ?profileId,
      'profileType': ?profileType,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      as2Id: pulumi.decodeOptionalInput(map['as2Id'], pulumi.decodeString),
      certificateIds: pulumi.decodeOptionalInput(
        map['certificateIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      profileId: pulumi.decodeOptionalInput(
        map['profileId'],
        pulumi.decodeString,
      ),
      profileType: pulumi.decodeOptionalInput(
        map['profileType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
