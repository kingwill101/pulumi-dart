// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_initial_response_setting_code_hook_post_code_hook_specification_success_conditional_conditional_branch_next_step_dialog_action.dart';
import 'v2models_intent_initial_response_setting_code_hook_post_code_hook_specification_success_conditional_conditional_branch_next_step_intent.dart';

class const V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStep({
  /// Configuration block for action that the bot executes at runtime when the conversation reaches this step. See `dialogAction`.
  final pulumi.Input<
    V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepDialogAction?
  >?
  dialogAction,

  /// Configuration block for override settings to configure the intent state. See `intent`.
  final pulumi.Input<
    V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepIntent?
  >?
  intent,

  /// Map of key/value pairs representing session-specific context information. It contains application information passed between Amazon Lex and a client application.
  final pulumi.Input<Map<String, String>?>? sessionAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dialogAction':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepDialogAction,
            Map<String, dynamic>
          >(dialogAction, (value) => value.toMap()),
      'intent':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepIntent,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'sessionAttributes': ?sessionAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogAction: pulumi.decodeOptionalObjectInput(
        map['dialogAction'],
        V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepDialogAction
            .fromMap,
      ),
      intent: pulumi.decodeOptionalObjectInput(
        map['intent'],
        V2modelsIntentInitialResponseSettingCodeHookPostCodeHookSpecificationSuccessConditionalConditionalBranchNextStepIntent
            .fromMap,
      ),
      sessionAttributes: pulumi.decodeOptionalInput(
        map['sessionAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
