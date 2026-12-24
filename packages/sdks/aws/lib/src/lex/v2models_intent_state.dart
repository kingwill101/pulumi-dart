// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_closing_setting.dart';
import 'v2models_intent_confirmation_setting.dart';
import 'v2models_intent_dialog_code_hook.dart';
import 'v2models_intent_fulfillment_code_hook.dart';
import 'v2models_intent_initial_response_setting.dart';
import 'v2models_intent_input_context.dart';
import 'v2models_intent_kendra_configuration.dart';
import 'v2models_intent_output_context.dart';
import 'v2models_intent_qna_intent_configuration.dart';
import 'v2models_intent_sample_utterance.dart';
import 'v2models_intent_slot_priority.dart';
import 'v2models_intent_timeouts.dart';

/// Input properties used for looking up and filtering V2modelsIntent resources.
class const V2modelsIntentState({
  /// Identifier of the bot associated with this intent.
  final pulumi.Input<String?>? botId,

  /// Version of the bot associated with this intent.
  final pulumi.Input<String?>? botVersion,

  /// Configuration block for the response that Amazon Lex sends to the user when the intent is closed. See `closingSetting`.
  final pulumi.Input<V2modelsIntentClosingSetting?>? closingSetting,

  /// Configuration block for prompts that Amazon Lex sends to the user to confirm the completion of an intent. If the user answers "no," the settings contain a statement that is sent to the user to end the intent. If you configure this block without `prompt_specification.*.prompt_attempts_specification`, AWS will provide default configurations for `Initial` and `Retry1` `promptAttemptsSpecification`s. This will cause Terraform to report differences. Use the `confirmationSetting` configuration above in the Basic Usage example to avoid differences resulting from AWS default configuration. See `confirmationSetting`.
  final pulumi.Input<V2modelsIntentConfirmationSetting?>? confirmationSetting,

  /// Timestamp of the date and time that the intent was created.
  final pulumi.Input<String?>? creationDateTime,

  /// Description of the intent. Use the description to help identify the intent in lists.
  final pulumi.Input<String?>? description,

  /// Configuration block for invoking the alias Lambda function for each user input. You can invoke this Lambda function to personalize user interaction. See `dialogCodeHook`.
  final pulumi.Input<V2modelsIntentDialogCodeHook?>? dialogCodeHook,

  /// Configuration block for invoking the alias Lambda function when the intent is ready for fulfillment. You can invoke this function to complete the bot's transaction with the user. See `fulfillmentCodeHook`.
  final pulumi.Input<V2modelsIntentFulfillmentCodeHook?>? fulfillmentCodeHook,

  /// Configuration block for the response that is sent to the user at the beginning of a conversation, before eliciting slot values. See `initialResponseSetting`.
  final pulumi.Input<V2modelsIntentInitialResponseSetting?>?
  initialResponseSetting,

  /// Configuration blocks for contexts that must be active for this intent to be considered by Amazon Lex. When an intent has an input context list, Amazon Lex only considers using the intent in an interaction with the user when the specified contexts are included in the active context list for the session. If the contexts are not active, then Amazon Lex will not use the intent. A context can be automatically activated using the outputContexts property or it can be set at runtime. See `inputContext`.
  final pulumi.Input<List<V2modelsIntentInputContext>?>? inputContexts,

  /// Unique identifier for the intent.
  final pulumi.Input<String?>? intentId,

  /// Configuration block for information required to use the AMAZON.KendraSearchIntent intent to connect to an Amazon Kendra index. The AMAZON.KendraSearchIntent intent is called when Amazon Lex can't determine another intent to invoke. Cannot be used with `qnaIntentConfiguration`. See `kendraConfiguration`.
  final pulumi.Input<V2modelsIntentKendraConfiguration?>? kendraConfiguration,

  /// Timestamp of the last time that the intent was modified.
  final pulumi.Input<String?>? lastUpdatedDateTime,

  /// Identifier of the language and locale where this intent is used. All of the bots, slot types, and slots used by the intent must have the same locale.
  final pulumi.Input<String?>? localeId,

  /// Name of the intent. Intent names must be unique in the locale that contains the intent and cannot match the name of any built-in intent.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Configuration blocks for contexts that the intent activates when it is fulfilled. You can use an output context to indicate the intents that Amazon Lex should consider for the next turn of the conversation with a customer. When you use the outputContextsList property, all of the contexts specified in the list are activated when the intent is fulfilled. You can set up to 10 output contexts. You can also set the number of conversation turns that the context should be active, or the length of time that the context should be active. See `outputContext`.
  final pulumi.Input<List<V2modelsIntentOutputContext>?>? outputContexts,

  /// Identifier for the built-in intent to base this intent on.
  final pulumi.Input<String?>? parentIntentSignature,

  /// Configuration block for QnA intent settings. This is used when `parentIntentSignature` is set to `AMAZON.QnAIntent`. Cannot be used with `kendraConfiguration`. See `qnaIntentConfiguration`.
  final pulumi.Input<V2modelsIntentQnaIntentConfiguration?>?
  qnaIntentConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for strings that a user might say to signal the intent. See `sampleUtterance`.
  final pulumi.Input<List<V2modelsIntentSampleUtterance>?>? sampleUtterances,

  /// Configuration block for a new list of slots and their priorities that are contained by the intent. This is ignored on create and only valid for updates. See `slotPriority`.
  final pulumi.Input<List<V2modelsIntentSlotPriority>?>? slotPriorities,
  final pulumi.Input<V2modelsIntentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botId': ?botId,
      'botVersion': ?botVersion,
      'closingSetting':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentClosingSetting,
            Map<String, dynamic>
          >(closingSetting, (value) => value.toMap()),
      'confirmationSetting':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSetting,
            Map<String, dynamic>
          >(confirmationSetting, (value) => value.toMap()),
      'creationDateTime': ?creationDateTime,
      'description': ?description,
      'dialogCodeHook':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentDialogCodeHook,
            Map<String, dynamic>
          >(dialogCodeHook, (value) => value.toMap()),
      'fulfillmentCodeHook':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentFulfillmentCodeHook,
            Map<String, dynamic>
          >(fulfillmentCodeHook, (value) => value.toMap()),
      'initialResponseSetting':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSetting,
            Map<String, dynamic>
          >(initialResponseSetting, (value) => value.toMap()),
      'inputContexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsIntentInputContext>,
            List<Map<String, dynamic>>
          >(
            inputContexts,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentInputContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'intentId': ?intentId,
      'kendraConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentKendraConfiguration,
            Map<String, dynamic>
          >(kendraConfiguration, (value) => value.toMap()),
      'lastUpdatedDateTime': ?lastUpdatedDateTime,
      'localeId': ?localeId,
      'name': ?name,
      'outputContexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsIntentOutputContext>,
            List<Map<String, dynamic>>
          >(
            outputContexts,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentOutputContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parentIntentSignature': ?parentIntentSignature,
      'qnaIntentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentQnaIntentConfiguration,
            Map<String, dynamic>
          >(qnaIntentConfiguration, (value) => value.toMap()),
      'region': ?region,
      'sampleUtterances':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsIntentSampleUtterance>,
            List<Map<String, dynamic>>
          >(
            sampleUtterances,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentSampleUtterance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slotPriorities':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsIntentSlotPriority>,
            List<Map<String, dynamic>>
          >(
            slotPriorities,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentSlotPriority,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botId: pulumi.decodeOptionalInput(map['botId'], pulumi.decodeString),
      botVersion: pulumi.decodeOptionalInput(
        map['botVersion'],
        pulumi.decodeString,
      ),
      closingSetting: pulumi.decodeOptionalObjectInput(
        map['closingSetting'],
        V2modelsIntentClosingSetting.fromMap,
      ),
      confirmationSetting: pulumi.decodeOptionalObjectInput(
        map['confirmationSetting'],
        V2modelsIntentConfirmationSetting.fromMap,
      ),
      creationDateTime: pulumi.decodeOptionalInput(
        map['creationDateTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dialogCodeHook: pulumi.decodeOptionalObjectInput(
        map['dialogCodeHook'],
        V2modelsIntentDialogCodeHook.fromMap,
      ),
      fulfillmentCodeHook: pulumi.decodeOptionalObjectInput(
        map['fulfillmentCodeHook'],
        V2modelsIntentFulfillmentCodeHook.fromMap,
      ),
      initialResponseSetting: pulumi.decodeOptionalObjectInput(
        map['initialResponseSetting'],
        V2modelsIntentInitialResponseSetting.fromMap,
      ),
      inputContexts: pulumi.decodeOptionalInput(
        map['inputContexts'],
        (value) =>
            pulumi.decodeObjectList(value, V2modelsIntentInputContext.fromMap),
      ),
      intentId: pulumi.decodeOptionalInput(
        map['intentId'],
        pulumi.decodeString,
      ),
      kendraConfiguration: pulumi.decodeOptionalObjectInput(
        map['kendraConfiguration'],
        V2modelsIntentKendraConfiguration.fromMap,
      ),
      lastUpdatedDateTime: pulumi.decodeOptionalInput(
        map['lastUpdatedDateTime'],
        pulumi.decodeString,
      ),
      localeId: pulumi.decodeOptionalInput(
        map['localeId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputContexts: pulumi.decodeOptionalInput(
        map['outputContexts'],
        (value) =>
            pulumi.decodeObjectList(value, V2modelsIntentOutputContext.fromMap),
      ),
      parentIntentSignature: pulumi.decodeOptionalInput(
        map['parentIntentSignature'],
        pulumi.decodeString,
      ),
      qnaIntentConfiguration: pulumi.decodeOptionalObjectInput(
        map['qnaIntentConfiguration'],
        V2modelsIntentQnaIntentConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sampleUtterances: pulumi.decodeOptionalInput(
        map['sampleUtterances'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsIntentSampleUtterance.fromMap,
        ),
      ),
      slotPriorities: pulumi.decodeOptionalInput(
        map['slotPriorities'],
        (value) =>
            pulumi.decodeObjectList(value, V2modelsIntentSlotPriority.fromMap),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        V2modelsIntentTimeouts.fromMap,
      ),
    );
  }
}
