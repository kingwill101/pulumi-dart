// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StudioLifecycleConfig resources.
class const StudioLifecycleConfigState({
  /// The ARN assigned by AWS to this Studio Lifecycle Config.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The App type that the Lifecycle Configuration is attached to. Valid values are `JupyterServer`, `JupyterLab`, `CodeEditor` and `KernelGateway`.
  final pulumi.Input<String?>? studioLifecycleConfigAppType,

  /// The content of your Studio Lifecycle Configuration script. This content must be base64 encoded.
  final pulumi.Input<String?>? studioLifecycleConfigContent,

  /// The name of the Studio Lifecycle Configuration to create.
  final pulumi.Input<String?>? studioLifecycleConfigName,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'region': ?region,
      'studioLifecycleConfigAppType': ?studioLifecycleConfigAppType,
      'studioLifecycleConfigContent': ?studioLifecycleConfigContent,
      'studioLifecycleConfigName': ?studioLifecycleConfigName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      studioLifecycleConfigAppType: pulumi.decodeOptionalInput(
        map['studioLifecycleConfigAppType'],
        pulumi.decodeString,
      ),
      studioLifecycleConfigContent: pulumi.decodeOptionalInput(
        map['studioLifecycleConfigContent'],
        pulumi.decodeString,
      ),
      studioLifecycleConfigName: pulumi.decodeOptionalInput(
        map['studioLifecycleConfigName'],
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
