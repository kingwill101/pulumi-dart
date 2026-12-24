// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_confirmation_setting_prompt_specification_message_group.dart';
import 'v2models_intent_confirmation_setting_prompt_specification_prompt_attempts_specification.dart';

class const V2modelsIntentConfirmationSettingPromptSpecification({
  /// Whether the user can interrupt a speech prompt from the bot.
  final pulumi.Input<bool?>? allowInterrupt,

  /// Maximum number of times the bot tries to elicit a response from the user using this prompt.
  required final pulumi.Input<int> maxRetries,

  /// Configuration block for messages that Amazon Lex can send to the user. Amazon Lex chooses the actual message to send at runtime. See `messageGroup`.
  final pulumi.Input<
    List<V2modelsIntentConfirmationSettingPromptSpecificationMessageGroup>?
  >?
  messageGroups,

  /// How a message is selected from a message group among retries. Valid values are `Random` and `Ordered`.
  final pulumi.Input<String?>? messageSelectionStrategy,

  /// Configuration block for advanced settings on each attempt of the prompt. See `promptAttemptsSpecification`.
  final pulumi.Input<
    List<
      V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecification
    >?
  >?
  promptAttemptsSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInterrupt': ?allowInterrupt,
      'maxRetries': maxRetries,
      'messageGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsIntentConfirmationSettingPromptSpecificationMessageGroup
            >,
            List<Map<String, dynamic>>
          >(
            messageGroups,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentConfirmationSettingPromptSpecificationMessageGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'messageSelectionStrategy': ?messageSelectionStrategy,
      'promptAttemptsSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecification
            >,
            List<Map<String, dynamic>>
          >(
            promptAttemptsSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInterrupt: pulumi.decodeOptionalInput(
        map['allowInterrupt'],
        pulumi.decodeBool,
      ),
      maxRetries: pulumi.decodeInput(map['maxRetries'], pulumi.decodeInt),
      messageGroups: pulumi.decodeOptionalInput(
        map['messageGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsIntentConfirmationSettingPromptSpecificationMessageGroup
              .fromMap,
        ),
      ),
      messageSelectionStrategy: pulumi.decodeOptionalInput(
        map['messageSelectionStrategy'],
        pulumi.decodeString,
      ),
      promptAttemptsSpecifications: pulumi.decodeOptionalInput(
        map['promptAttemptsSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecification
              .fromMap,
        ),
      ),
    );
  }
}
