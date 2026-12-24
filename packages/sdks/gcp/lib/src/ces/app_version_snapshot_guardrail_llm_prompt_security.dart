// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_guardrail_llm_prompt_security_custom_policy.dart';
import 'app_version_snapshot_guardrail_llm_prompt_security_default_setting.dart';

class const AppVersionSnapshotGuardrailLlmPromptSecurity({
  /// (Output)
  /// Guardrail that blocks the conversation if the LLM response is considered
  /// violating the policy based on the LLM classification.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicy>?
  >?
  customPolicies,

  /// (Output)
  /// Configuration for default system security settings.
  /// Structure is documented below.
  final pulumi.Input<
    List<AppVersionSnapshotGuardrailLlmPromptSecurityDefaultSetting>?
  >?
  defaultSettings,

  /// (Output)
  /// If an error occurs during the policy check, fail open and do not trigger
  /// the guardrail.
  final pulumi.Input<bool?>? failOpen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicy>,
            List<Map<String, dynamic>>
          >(
            customPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotGuardrailLlmPromptSecurityDefaultSetting>,
            List<Map<String, dynamic>>
          >(
            defaultSettings,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotGuardrailLlmPromptSecurityDefaultSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': ?failOpen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPolicies: pulumi.decodeOptionalInput(
        map['customPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailLlmPromptSecurityCustomPolicy.fromMap,
        ),
      ),
      defaultSettings: pulumi.decodeOptionalInput(
        map['defaultSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotGuardrailLlmPromptSecurityDefaultSetting.fromMap,
        ),
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
    );
  }
}
