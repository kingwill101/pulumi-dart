// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_action.dart';
import 'guardrail_code_callback.dart';
import 'guardrail_content_filter.dart';
import 'guardrail_llm_policy.dart';
import 'guardrail_llm_prompt_security.dart';
import 'guardrail_model_safety.dart';

/// Input properties used for looking up and filtering Guardrail resources.
class const GuardrailState({
  /// Action that is taken when a certain precondition is met.
  /// Structure is documented below.
  final pulumi.Input<GuardrailAction?>? action,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? app,

  /// Guardrail that blocks the conversation based on the code callbacks
  /// provided.
  /// Structure is documented below.
  final pulumi.Input<GuardrailCodeCallback?>? codeCallback,

  /// Guardrail that bans certain content from being used in the conversation.
  /// Structure is documented below.
  final pulumi.Input<GuardrailContentFilter?>? contentFilter,

  /// Timestamp when the guardrail was created.
  final pulumi.Input<String?>? createTime,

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
  final pulumi.Input<String?>? displayName,

  /// Whether the guardrail is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Etag used to ensure the object hasn't changed during a read-modify-write
  /// operation. If the etag is empty, the update will overwrite any concurrent
  /// changes.
  final pulumi.Input<String?>? etag,

  /// The ID to use for the guardrail, which will become the final component of
  /// the guardrail's resource name. If not provided, a unique ID will be
  /// automatically assigned for the guardrail.
  final pulumi.Input<String?>? guardrailId,

  /// Guardrail that blocks the conversation if the LLM response is considered
  /// violating the policy based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPolicy?>? llmPolicy,

  /// Guardrail that blocks the conversation if the input is considered unsafe
  /// based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPromptSecurity?>? llmPromptSecurity,

  /// Resource ID segment making up resource `name`. It identifies the resource within its parent collection as described in https://google.aip.dev/122.
  final pulumi.Input<String?>? location,

  /// Model safety settings overrides. When this is set, it will override the
  /// default settings and trigger the guardrail if the response is considered
  /// unsafe.
  /// Structure is documented below.
  final pulumi.Input<GuardrailModelSafety?>? modelSafety,

  /// Identifier. The unique identifier of the guardrail.
  /// Format:
  /// `projects/{project}/locations/{location}/apps/{app}/guardrails/{guardrail}`
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Timestamp when the guardrail was last updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'app': ?app,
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
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'etag': ?etag,
      'guardrailId': ?guardrailId,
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
      'location': ?location,
      'modelSafety':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailModelSafety,
            Map<String, dynamic>
          >(modelSafety, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        GuardrailAction.fromMap,
      ),
      app: pulumi.decodeOptionalInput(map['app'], pulumi.decodeString),
      codeCallback: pulumi.decodeOptionalObjectInput(
        map['codeCallback'],
        GuardrailCodeCallback.fromMap,
      ),
      contentFilter: pulumi.decodeOptionalObjectInput(
        map['contentFilter'],
        GuardrailContentFilter.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      guardrailId: pulumi.decodeOptionalInput(
        map['guardrailId'],
        pulumi.decodeString,
      ),
      llmPolicy: pulumi.decodeOptionalObjectInput(
        map['llmPolicy'],
        GuardrailLlmPolicy.fromMap,
      ),
      llmPromptSecurity: pulumi.decodeOptionalObjectInput(
        map['llmPromptSecurity'],
        GuardrailLlmPromptSecurity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modelSafety: pulumi.decodeOptionalObjectInput(
        map['modelSafety'],
        GuardrailModelSafety.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
