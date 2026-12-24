// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_llm_prompt_security_custom_policy_model_settings.dart';

class const GuardrailLlmPromptSecurityCustomPolicy({
  /// By default, the LLM policy check is bypassed for short utterances.
  /// Enabling this setting applies the policy check to all utterances,
  /// including those that would normally be skipped.
  final pulumi.Input<bool?>? allowShortUtterance,

  /// If an error occurs during the policy check, fail open and do not trigger
  /// the guardrail.
  final pulumi.Input<bool?>? failOpen,

  /// When checking this policy, consider the last 'n' messages in the
  /// conversation.
  /// When not set a default value of 10 will be used.
  final pulumi.Input<int?>? maxConversationMessages,

  /// Model settings contains various configurations for the LLM model.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPromptSecurityCustomPolicyModelSettings?>?
  modelSettings,

  /// Defines when to apply the policy check during the conversation. If set to
  /// `POLICY_SCOPE_UNSPECIFIED`, the policy will be applied to the user input.
  /// When applying the policy to the agent response, additional latency will
  /// be introduced before the agent can respond.
  /// Possible values:
  /// USER_QUERY
  /// AGENT_RESPONSE
  /// USER_QUERY_AND_AGENT_RESPONSE
  required final pulumi.Input<String> policyScope,

  /// Policy prompt.
  required final pulumi.Input<String> prompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowShortUtterance': ?allowShortUtterance,
      'failOpen': ?failOpen,
      'maxConversationMessages': ?maxConversationMessages,
      'modelSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailLlmPromptSecurityCustomPolicyModelSettings,
            Map<String, dynamic>
          >(modelSettings, (value) => value.toMap()),
      'policyScope': policyScope,
      'prompt': prompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowShortUtterance: pulumi.decodeOptionalInput(
        map['allowShortUtterance'],
        pulumi.decodeBool,
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
      maxConversationMessages: pulumi.decodeOptionalInput(
        map['maxConversationMessages'],
        pulumi.decodeInt,
      ),
      modelSettings: pulumi.decodeOptionalObjectInput(
        map['modelSettings'],
        GuardrailLlmPromptSecurityCustomPolicyModelSettings.fromMap,
      ),
      policyScope: pulumi.decodeInput(map['policyScope'], pulumi.decodeString),
      prompt: pulumi.decodeInput(map['prompt'], pulumi.decodeString),
    );
  }
}
