// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_confirmation_setting_code_hook.dart';
import 'v2models_intent_confirmation_setting_confirmation_conditional.dart';
import 'v2models_intent_confirmation_setting_confirmation_next_step.dart';
import 'v2models_intent_confirmation_setting_confirmation_response.dart';
import 'v2models_intent_confirmation_setting_declination_conditional.dart';
import 'v2models_intent_confirmation_setting_declination_next_step.dart';
import 'v2models_intent_confirmation_setting_declination_response.dart';
import 'v2models_intent_confirmation_setting_elicitation_code_hook.dart';
import 'v2models_intent_confirmation_setting_failure_conditional.dart';
import 'v2models_intent_confirmation_setting_failure_next_step.dart';
import 'v2models_intent_confirmation_setting_failure_response.dart';
import 'v2models_intent_confirmation_setting_prompt_specification.dart';

class const V2modelsIntentConfirmationSetting({
  /// Whether the intent's confirmation is sent to the user. When this field is false, confirmation and declination responses aren't sent. If the active field isn't specified, the default is true.
  final pulumi.Input<bool?>? active,

  /// Configuration block for the intent's confirmation step. The dialog code hook is triggered based on these invocation settings when the confirmation next step or declination next step or failure next step is `invokeDialogCodeHook`.  See `codeHook`.
  final pulumi.Input<V2modelsIntentConfirmationSettingCodeHook?>? codeHook,

  /// Configuration block for conditional branches to evaluate after the intent is closed. See `confirmationConditional`.
  final pulumi.Input<V2modelsIntentConfirmationSettingConfirmationConditional?>?
  confirmationConditional,

  /// Configuration block for the next step that the bot executes when the customer confirms the intent. See `confirmationNextStep`.
  final pulumi.Input<V2modelsIntentConfirmationSettingConfirmationNextStep?>?
  confirmationNextStep,

  /// Configuration block for message groups that Amazon Lex uses to respond the user input. See `confirmationResponse`.
  final pulumi.Input<V2modelsIntentConfirmationSettingConfirmationResponse?>?
  confirmationResponse,

  /// Configuration block for conditional branches to evaluate after the intent is declined. See `declinationConditional`.
  final pulumi.Input<V2modelsIntentConfirmationSettingDeclinationConditional?>?
  declinationConditional,

  /// Configuration block for the next step that the bot executes when the customer declines the intent. See `declinationNextStep`.
  final pulumi.Input<V2modelsIntentConfirmationSettingDeclinationNextStep?>?
  declinationNextStep,

  /// Configuration block for when the user answers "no" to the question defined in `promptSpecification`, Amazon Lex responds with this response to acknowledge that the intent was canceled. See `declinationResponse`.
  final pulumi.Input<V2modelsIntentConfirmationSettingDeclinationResponse?>?
  declinationResponse,

  /// Configuration block for when the code hook is invoked during confirmation prompt retries. See `elicitationCodeHook`.
  final pulumi.Input<V2modelsIntentConfirmationSettingElicitationCodeHook?>?
  elicitationCodeHook,

  /// Configuration block for conditional branches. Branches are evaluated in the order that they are entered in the list. The first branch with a condition that evaluates to true is executed. The last branch in the list is the default branch. The default branch should not have any condition expression. The default branch is executed if no other branch has a matching condition. See `failureConditional`.
  final pulumi.Input<V2modelsIntentConfirmationSettingFailureConditional?>?
  failureConditional,

  /// Configuration block for the next step to take in the conversation if the confirmation step fails. See `failureNextStep`.
  final pulumi.Input<V2modelsIntentConfirmationSettingFailureNextStep?>?
  failureNextStep,

  /// Configuration block for message groups that Amazon Lex uses to respond the user input. See `failureResponse`.
  final pulumi.Input<V2modelsIntentConfirmationSettingFailureResponse?>?
  failureResponse,

  /// Configuration block for prompting the user to confirm the intent. This question should have a yes or no answer. Amazon Lex uses this prompt to ensure that the user acknowledges that the intent is ready for fulfillment. See `promptSpecification`.
  final pulumi.Input<V2modelsIntentConfirmationSettingPromptSpecification?>?
  promptSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'codeHook':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHook,
            Map<String, dynamic>
          >(codeHook, (value) => value.toMap()),
      'confirmationConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingConfirmationConditional,
            Map<String, dynamic>
          >(confirmationConditional, (value) => value.toMap()),
      'confirmationNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingConfirmationNextStep,
            Map<String, dynamic>
          >(confirmationNextStep, (value) => value.toMap()),
      'confirmationResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingConfirmationResponse,
            Map<String, dynamic>
          >(confirmationResponse, (value) => value.toMap()),
      'declinationConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingDeclinationConditional,
            Map<String, dynamic>
          >(declinationConditional, (value) => value.toMap()),
      'declinationNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingDeclinationNextStep,
            Map<String, dynamic>
          >(declinationNextStep, (value) => value.toMap()),
      'declinationResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingDeclinationResponse,
            Map<String, dynamic>
          >(declinationResponse, (value) => value.toMap()),
      'elicitationCodeHook':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingElicitationCodeHook,
            Map<String, dynamic>
          >(elicitationCodeHook, (value) => value.toMap()),
      'failureConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureConditional,
            Map<String, dynamic>
          >(failureConditional, (value) => value.toMap()),
      'failureNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureNextStep,
            Map<String, dynamic>
          >(failureNextStep, (value) => value.toMap()),
      'failureResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingFailureResponse,
            Map<String, dynamic>
          >(failureResponse, (value) => value.toMap()),
      'promptSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingPromptSpecification,
            Map<String, dynamic>
          >(promptSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptionalInput(map['active'], pulumi.decodeBool),
      codeHook: pulumi.decodeOptionalObjectInput(
        map['codeHook'],
        V2modelsIntentConfirmationSettingCodeHook.fromMap,
      ),
      confirmationConditional: pulumi.decodeOptionalObjectInput(
        map['confirmationConditional'],
        V2modelsIntentConfirmationSettingConfirmationConditional.fromMap,
      ),
      confirmationNextStep: pulumi.decodeOptionalObjectInput(
        map['confirmationNextStep'],
        V2modelsIntentConfirmationSettingConfirmationNextStep.fromMap,
      ),
      confirmationResponse: pulumi.decodeOptionalObjectInput(
        map['confirmationResponse'],
        V2modelsIntentConfirmationSettingConfirmationResponse.fromMap,
      ),
      declinationConditional: pulumi.decodeOptionalObjectInput(
        map['declinationConditional'],
        V2modelsIntentConfirmationSettingDeclinationConditional.fromMap,
      ),
      declinationNextStep: pulumi.decodeOptionalObjectInput(
        map['declinationNextStep'],
        V2modelsIntentConfirmationSettingDeclinationNextStep.fromMap,
      ),
      declinationResponse: pulumi.decodeOptionalObjectInput(
        map['declinationResponse'],
        V2modelsIntentConfirmationSettingDeclinationResponse.fromMap,
      ),
      elicitationCodeHook: pulumi.decodeOptionalObjectInput(
        map['elicitationCodeHook'],
        V2modelsIntentConfirmationSettingElicitationCodeHook.fromMap,
      ),
      failureConditional: pulumi.decodeOptionalObjectInput(
        map['failureConditional'],
        V2modelsIntentConfirmationSettingFailureConditional.fromMap,
      ),
      failureNextStep: pulumi.decodeOptionalObjectInput(
        map['failureNextStep'],
        V2modelsIntentConfirmationSettingFailureNextStep.fromMap,
      ),
      failureResponse: pulumi.decodeOptionalObjectInput(
        map['failureResponse'],
        V2modelsIntentConfirmationSettingFailureResponse.fromMap,
      ),
      promptSpecification: pulumi.decodeOptionalObjectInput(
        map['promptSpecification'],
        V2modelsIntentConfirmationSettingPromptSpecification.fromMap,
      ),
    );
  }
}
