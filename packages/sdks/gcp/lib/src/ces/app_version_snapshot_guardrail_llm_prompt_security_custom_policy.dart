// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_llm_prompt_security_custom_policy_model_setting.dart';

class const AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicy({
  /// (Output)
  /// If an error occurs during the policy check, fail open and do not trigger
  /// the guardrail.
  final pulumi.Input<bool?>? failOpen,

  /// (Output)
  /// When checking this policy, consider the last 'n' messages in the
  /// conversation.
  /// When not set a default value of 10 will be used.
  final pulumi.Input<int?>? maxConversationMessages,

  /// (Output)
  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicyModelSetting>?
  >?
  modelSettings,

  /// (Output)
  /// Defines when to apply the policy check during the conversation. If set to
  /// `POLICY_SCOPE_UNSPECIFIED`, the policy will be applied to the user input.
  /// When applying the policy to the agent response, additional latency will
  /// be introduced before the agent can respond.
  /// Possible values:
  /// USER_QUERY
  /// AGENT_RESPONSE
  /// USER_QUERY_AND_AGENT_RESPONSE
  final pulumi.Input<String?>? policyScope,

  /// (Output)
  /// The prompt definition. If not set, default prompt will be used.
  final pulumi.Input<String?>? prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failOpen': ?failOpen,
      'maxConversationMessages': ?maxConversationMessages,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicyModelSetting
            >,
            List<Map<String, dynamic>>
          >(
            modelSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicyModelSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policyScope': ?policyScope,
      'prompt': ?prompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
      maxConversationMessages: pulumi.decodeOptionalInput(
        map['maxConversationMessages'],
        pulumi.decodeInt,
      ),
      modelSettings: pulumi.decodeOptionalInput(
        map['modelSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicyModelSetting
              .fromMap,
        ),
      ),
      policyScope: pulumi.decodeOptionalInput(
        map['policyScope'],
        pulumi.decodeString,
      ),
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
    );
  }
}
