// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspacesweb_user_access_logging_settings_user_access_logging_settings_args_doc}
/// The set of arguments for UserAccessLoggingSettings.
/// {@endtemplate}
/// {@macro pulumi_workspacesweb_user_access_logging_settings_user_access_logging_settings_args_doc}
class const UserAccessLoggingSettingsArgs({
  /// ARN of the Kinesis stream.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> kinesisStreamArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kinesisStreamArn': kinesisStreamArn,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kinesisStreamArn: pulumi.decodeInput(
        map['kinesisStreamArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
