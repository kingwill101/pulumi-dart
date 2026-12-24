// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_closing_setting_conditional_default_branch_next_step_dialog_action.dart';
import 'v2models_intent_closing_setting_conditional_default_branch_next_step_intent.dart';

class const V2modelsIntentClosingSettingConditionalDefaultBranchNextStep({
  /// Configuration block for action that the bot executes at runtime when the conversation reaches this step. See `dialogAction`.
  final pulumi.Input<
    V2modelsIntentClosingSettingConditionalDefaultBranchNextStepDialogAction?
  >?
  dialogAction,

  /// Configuration block for override settings to configure the intent state. See `intent`.
  final pulumi.Input<
    V2modelsIntentClosingSettingConditionalDefaultBranchNextStepIntent?
  >?
  intent,

  /// Map of key/value pairs representing session-specific context information. It contains application information passed between Amazon Lex and a client application.
  final pulumi.Input<Map<String, String>?>? sessionAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dialogAction':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSettingConditionalDefaultBranchNextStepDialogAction,
            Map<String, dynamic>
          >(dialogAction, (value) => value.toMap()),
      'intent':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSettingConditionalDefaultBranchNextStepIntent,
            Map<String, dynamic>
          >(intent, (value) => value.toMap()),
      'sessionAttributes': ?sessionAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogAction: pulumi.decodeOptionalObjectInput(
        map['dialogAction'],
        V2modelsIntentClosingSettingConditionalDefaultBranchNextStepDialogAction
            .fromMap,
      ),
      intent: pulumi.decodeOptionalObjectInput(
        map['intent'],
        V2modelsIntentClosingSettingConditionalDefaultBranchNextStepIntent
            .fromMap,
      ),
      sessionAttributes: pulumi.decodeOptionalInput(
        map['sessionAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
