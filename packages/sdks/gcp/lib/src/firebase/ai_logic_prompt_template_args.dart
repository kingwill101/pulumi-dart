// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_firebase_ai_logic_prompt_template_ai_logic_prompt_template_args_doc}
/// The set of arguments for AiLogicPromptTemplate.
/// {@endtemplate}
/// {@macro pulumi_firebase_ai_logic_prompt_template_ai_logic_prompt_template_args_doc}
class const AiLogicPromptTemplateArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the PromptTemplate.
  final pulumi.Input<String?>? displayName,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// For the `global` location only. If true, the write operation (create,
  /// update, or delete) will apply to the global region only. Otherwise, the
  /// operation will also propagate to all applicable regions.
  final pulumi.Input<bool?>? regionalPropagationDisabled,

  /// The unique ID of the PromptTemplate, which is the final component of the
  /// PromptTemplate's resource name.
  required final pulumi.Input<String> templateId,

  /// The [Dotprompt](https://google.github.io/dotprompt/getting-started) raw template string.
  required final pulumi.Input<String> templateString,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
      'regionalPropagationDisabled': ?regionalPropagationDisabled,
      'templateId': templateId,
      'templateString': templateString,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionalPropagationDisabled: pulumi.decodeOptionalInput(
        map['regionalPropagationDisabled'],
        pulumi.decodeBool,
      ),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
      templateString: pulumi.decodeInput(
        map['templateString'],
        pulumi.decodeString,
      ),
    );
  }
}
