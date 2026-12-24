// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_action.dart';
import 'guardrail_code_callback.dart';
import 'guardrail_content_filter.dart';
import 'guardrail_llm_policy.dart';
import 'guardrail_llm_prompt_security.dart';
import 'guardrail_model_safety.dart';

/// {@template pulumi_ces_guardrail_guardrail_args_doc}
/// The set of arguments for Guardrail.
/// {@endtemplate}
/// {@macro pulumi_ces_guardrail_guardrail_args_doc}
class const GuardrailArgs({
  /// Action that is taken when a certain precondition is met.
  /// Structure is documented below.
  final pulumi.Input<GuardrailAction?>? action,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> app,

  /// Guardrail that blocks the conversation based on the code callbacks
  /// provided.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallback?>? codeCallback,

  /// Guardrail that bans certain content from being used in the conversation.
  /// Structure is documented below.
  final pulumi.Input<GuardrailContentFilter?>? contentFilter,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the guardrail.
  final pulumi.Input<String?>? description,

  /// Display name of the guardrail.
  required final pulumi.Input<String> displayName,

  /// Whether the guardrail is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The ID to use for the guardrail, which will become the final component of
  /// the guardrail's resource name. If not provided, a unique ID will be
  /// automatically assigned for the guardrail.
  required final pulumi.Input<String> guardrailId,

  /// Guardrail that blocks the conversation if the LLM response is considered
  /// violating the policy based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPolicy?>? llmPolicy,

  /// Guardrail that blocks the conversation if the input is considered unsafe
  /// based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPromptSecurity?>? llmPromptSecurity,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  required final pulumi.Input<String> location,

  /// Model safety settings overrides. When this is set, it will override the
  /// default settings and trigger the guardrail if the response is considered
  /// unsafe.
  /// Structure is documented below.
  final pulumi.Input<GuardrailModelSafety?>? modelSafety,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'app': app,
      'codeCallback':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailCodeCallback,
            Map<String, dynamic>
          >(codeCallback, (value) => value.toMap()),
      'contentFilter':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailContentFilter,
            Map<String, dynamic>
          >(contentFilter, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': displayName,
      'enabled': ?enabled,
      'guardrailId': guardrailId,
      'llmPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailLlmPolicy,
            Map<String, dynamic>
          >(llmPolicy, (value) => value.toMap()),
      'llmPromptSecurity':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailLlmPromptSecurity,
            Map<String, dynamic>
          >(llmPromptSecurity, (value) => value.toMap()),
      'location': location,
      'modelSafety':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailModelSafety,
            Map<String, dynamic>
          >(modelSafety, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        GuardrailAction.fromMap,
      ),
      app: pulumi.decodeInput(map['app'], pulumi.decodeString),
      codeCallback: pulumi.decodeOptionalObjectInput(
        map['codeCallback'],
        GuardrailCodeCallback.fromMap,
      ),
      contentFilter: pulumi.decodeOptionalObjectInput(
        map['contentFilter'],
        GuardrailContentFilter.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      guardrailId: pulumi.decodeInput(map['guardrailId'], pulumi.decodeString),
      llmPolicy: pulumi.decodeOptionalObjectInput(
        map['llmPolicy'],
        GuardrailLlmPolicy.fromMap,
      ),
      llmPromptSecurity: pulumi.decodeOptionalObjectInput(
        map['llmPromptSecurity'],
        GuardrailLlmPromptSecurity.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      modelSafety: pulumi.decodeOptionalObjectInput(
        map['modelSafety'],
        GuardrailModelSafety.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
