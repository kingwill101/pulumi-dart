// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserAccessLoggingSettings resources.
class const UserAccessLoggingSettingsState({
  /// List of web portal ARNs that this user access logging settings resource is associated with.
  final pulumi.Input<List<String>?>? associatedPortalArns,

  /// ARN of the Kinesis stream.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? kinesisStreamArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the user access logging settings resource.
  final pulumi.Input<String?>? userAccessLoggingSettingsArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedPortalArns': ?associatedPortalArns,
      'kinesisStreamArn': ?kinesisStreamArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userAccessLoggingSettingsArn': ?userAccessLoggingSettingsArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedPortalArns: pulumi.decodeOptionalInput(
        map['associatedPortalArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kinesisStreamArn: pulumi.decodeOptionalInput(
        map['kinesisStreamArn'],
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
      userAccessLoggingSettingsArn: pulumi.decodeOptionalInput(
        map['userAccessLoggingSettingsArn'],
        pulumi.decodeString,
      ),
    );
  }
}
