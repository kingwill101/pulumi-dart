// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_prompt_get_prompt_args_doc}
/// Arguments for getPrompt.
/// {@endtemplate}
/// {@macro pulumi_connect_get_prompt_get_prompt_args_doc}
class const GetPromptArgs({
  /// Reference to the hosting Amazon Connect Instance
  required final pulumi.Input<String> instanceId,

  /// Returns information on a specific Prompt by name
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceId': instanceId,
      'name': name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
