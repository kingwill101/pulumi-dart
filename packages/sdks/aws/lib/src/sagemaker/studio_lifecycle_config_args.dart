// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sagemaker_studio_lifecycle_config_studio_lifecycle_config_args_doc}
/// The set of arguments for StudioLifecycleConfig.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_studio_lifecycle_config_studio_lifecycle_config_args_doc}
class const StudioLifecycleConfigArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The App type that the Lifecycle Configuration is attached to. Valid values are `JupyterServer`, `JupyterLab`, `CodeEditor` and `KernelGateway`.
  required final pulumi.Input<String> studioLifecycleConfigAppType,

  /// The content of your Studio Lifecycle Configuration script. This content must be base64 encoded.
  required final pulumi.Input<String> studioLifecycleConfigContent,

  /// The name of the Studio Lifecycle Configuration to create.
  required final pulumi.Input<String> studioLifecycleConfigName,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'studioLifecycleConfigAppType': studioLifecycleConfigAppType,
      'studioLifecycleConfigContent': studioLifecycleConfigContent,
      'studioLifecycleConfigName': studioLifecycleConfigName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      studioLifecycleConfigAppType: pulumi.decodeInput(
        map['studioLifecycleConfigAppType'],
        pulumi.decodeString,
      ),
      studioLifecycleConfigContent: pulumi.decodeInput(
        map['studioLifecycleConfigContent'],
        pulumi.decodeString,
      ),
      studioLifecycleConfigName: pulumi.decodeInput(
        map['studioLifecycleConfigName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
