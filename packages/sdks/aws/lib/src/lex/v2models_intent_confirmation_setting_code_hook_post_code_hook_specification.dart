// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_failure_conditional.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_failure_next_step.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_failure_response.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_success_conditional.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_success_next_step.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_success_response.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_timeout_conditional.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_timeout_next_step.dart';
import 'v2models_intent_confirmation_setting_code_hook_post_code_hook_specification_timeout_response.dart';

class const V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecification({
  /// Configuration block for conditional branches to evaluate after the dialog code hook throws an exception or returns with the State field of the Intent object set to Failed.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureConditional?
  >?
  failureConditional,

  /// Configuration block for the next step the bot runs after the dialog code hook throws an exception or returns with the State field of the Intent object set to Failed . See `failureNextStep`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureNextStep?
  >?
  failureNextStep,

  /// Configuration block for message groups that Amazon Lex uses to respond the user input. See `failureResponse`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureResponse?
  >?
  failureResponse,

  /// Configuration block for conditional branches to evaluate after the dialog code hook finishes successfully. See `successConditional`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessConditional?
  >?
  successConditional,

  /// Configuration block for the next step the bot runs after the dialog code hook finishes successfully. See `successNextStep`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessNextStep?
  >?
  successNextStep,

  /// Configuration block for message groups that Amazon Lex uses to respond the user input. See `successResponse`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessResponse?
  >?
  successResponse,

  /// Configuration block for conditional branches to evaluate if the code hook times out. See `timeoutConditional`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutConditional?
  >?
  timeoutConditional,

  /// Configuration block for the next step that the bot runs when the code hook times out. See `timeoutNextStep`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutNextStep?
  >?
  timeoutNextStep,

  /// Configuration block for a list of message groups that Amazon Lex uses to respond the user input. See `timeoutResponse`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutResponse?
  >?
  timeoutResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureConditional,
            Map<String, dynamic>
          >(failureConditional, (value) => value.toMap()),
      'failureNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureNextStep,
            Map<String, dynamic>
          >(failureNextStep, (value) => value.toMap()),
      'failureResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureResponse,
            Map<String, dynamic>
          >(failureResponse, (value) => value.toMap()),
      'successConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessConditional,
            Map<String, dynamic>
          >(successConditional, (value) => value.toMap()),
      'successNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessNextStep,
            Map<String, dynamic>
          >(successNextStep, (value) => value.toMap()),
      'successResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessResponse,
            Map<String, dynamic>
          >(successResponse, (value) => value.toMap()),
      'timeoutConditional':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutConditional,
            Map<String, dynamic>
          >(timeoutConditional, (value) => value.toMap()),
      'timeoutNextStep':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutNextStep,
            Map<String, dynamic>
          >(timeoutNextStep, (value) => value.toMap()),
      'timeoutResponse':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutResponse,
            Map<String, dynamic>
          >(timeoutResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureConditional: pulumi.decodeOptionalObjectInput(
        map['failureConditional'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureConditional
            .fromMap,
      ),
      failureNextStep: pulumi.decodeOptionalObjectInput(
        map['failureNextStep'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureNextStep
            .fromMap,
      ),
      failureResponse: pulumi.decodeOptionalObjectInput(
        map['failureResponse'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationFailureResponse
            .fromMap,
      ),
      successConditional: pulumi.decodeOptionalObjectInput(
        map['successConditional'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessConditional
            .fromMap,
      ),
      successNextStep: pulumi.decodeOptionalObjectInput(
        map['successNextStep'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessNextStep
            .fromMap,
      ),
      successResponse: pulumi.decodeOptionalObjectInput(
        map['successResponse'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationSuccessResponse
            .fromMap,
      ),
      timeoutConditional: pulumi.decodeOptionalObjectInput(
        map['timeoutConditional'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutConditional
            .fromMap,
      ),
      timeoutNextStep: pulumi.decodeOptionalObjectInput(
        map['timeoutNextStep'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutNextStep
            .fromMap,
      ),
      timeoutResponse: pulumi.decodeOptionalObjectInput(
        map['timeoutResponse'],
        V2modelsIntentConfirmationSettingCodeHookPostCodeHookSpecificationTimeoutResponse
            .fromMap,
      ),
    );
  }
}
