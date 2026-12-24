// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_llm_prompt_security_custom_policy.dart';
import 'guardrail_llm_prompt_security_default_settings.dart';

class const GuardrailLlmPromptSecurity({
  /// Guardrail that blocks the conversation if the LLM response is considered
  /// violating the policy based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPromptSecurityCustomPolicy?>? customPolicy,

  /// Configuration for default system security settings.
  /// Structure is documented below.
  final pulumi.Input<GuardrailLlmPromptSecurityDefaultSettings?>?
  defaultSettings,

  /// Determines the behavior when the guardrail encounters an LLM error.
  /// - If true: the guardrail is bypassed.
  /// - If false (default): the guardrail triggers/blocks.
  /// Note: If a custom policy is provided, this field is ignored in favor of
  /// the policy's 'failOpen' configuration.
  final pulumi.Input<bool?>? failOpen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailLlmPromptSecurityCustomPolicy,
            Map<String, dynamic>
          >(customPolicy, (value) => value.toMap()),
      'defaultSettings':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailLlmPromptSecurityDefaultSettings,
            Map<String, dynamic>
          >(defaultSettings, (value) => value.toMap()),
      'failOpen': ?failOpen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicy: pulumi.decodeOptionalObjectInput(
        map['customPolicy'],
        GuardrailLlmPromptSecurityCustomPolicy.fromMap,
      ),
      defaultSettings: pulumi.decodeOptionalObjectInput(
        map['defaultSettings'],
        GuardrailLlmPromptSecurityDefaultSettings.fromMap,
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
    );
  }
}
