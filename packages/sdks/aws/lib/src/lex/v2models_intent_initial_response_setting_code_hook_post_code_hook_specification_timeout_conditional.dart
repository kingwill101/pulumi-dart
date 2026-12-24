// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_initial_response_setting_code_hook_post_code_hook_specification_timeout_conditional_conditional_branch.dart';
import 'v2models_intent_initial_response_setting_code_hook_post_code_hook_specification_timeout_conditional_default_branch.dart';

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditional({
  /// Whether a conditional branch is active. When active is false, the conditions are not evaluated.
  required final pulumi.Input<bool> active,

  /// Configuration blocks for conditional branches. A conditional branch is made up of a condition, a response and a next step. The response and next step are executed when the condition is true. See `conditionalBranch`.
  final pulumi.Input<
    List<
      V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalConditionalBranch
    >?
  >?
  conditionalBranches,

  /// Configuration block for the conditional branch that should be followed when the conditions for other branches are not satisfied. A branch is made up of a condition, a response and a next step. See `defaultBranch`.
  final pulumi.Input<
    V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalDefaultBranch?
  >?
  defaultBranch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': active,
      'conditionalBranches':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalConditionalBranch
            >,
            List<Map<String, dynamic>>
          >(
            conditionalBranches,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalConditionalBranch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultBranch':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalDefaultBranch,
            Map<String, dynamic>
          >(defaultBranch, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeInput(map['active'], pulumi.decodeBool),
      conditionalBranches: pulumi.decodeOptionalInput(
        map['conditionalBranches'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalConditionalBranch
              .fromMap,
        ),
      ),
      defaultBranch: pulumi.decodeOptionalObjectInput(
        map['defaultBranch'],
        V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationTimeoutConditionalDefaultBranch
            .fromMap,
      ),
    );
  }
}
