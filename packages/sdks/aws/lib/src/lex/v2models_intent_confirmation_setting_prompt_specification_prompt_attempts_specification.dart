// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_confirmation_setting_prompt_specification_prompt_attempts_specification_allowed_input_types.dart';
import 'v2models_intent_confirmation_setting_prompt_specification_prompt_attempts_specification_audio_and_dtmf_input_specification.dart';
import 'v2models_intent_confirmation_setting_prompt_specification_prompt_attempts_specification_text_input_specification.dart';

class const V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecification({
  /// Whether the user can interrupt a speech prompt attempt from the bot.
  final pulumi.Input<bool?>? allowInterrupt,

  /// Configuration block for the allowed input types of the prompt attempt. See `allowedInputTypes`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes?
  >?
  allowedInputTypes,

  /// Configuration block for settings on audio and DTMF input. See `audioAndDtmfInputSpecification`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification?
  >?
  audioAndDtmfInputSpecification,

  /// Which attempt to configure. Valid values are `Initial`, `Retry1`, `Retry2`, `Retry3`, `Retry4`, `Retry5`.
  required final pulumi.Input<String> mapBlockKey,

  /// Configuration block for the settings on text input. See `textInputSpecification`.
  final pulumi.Input<
    V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification?
  >?
  textInputSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInterrupt': ?allowInterrupt,
      'allowedInputTypes':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes,
            Map<String, dynamic>
          >(allowedInputTypes, (value) => value.toMap()),
      'audioAndDtmfInputSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification,
            Map<String, dynamic>
          >(audioAndDtmfInputSpecification, (value) => value.toMap()),
      'mapBlockKey': mapBlockKey,
      'textInputSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification,
            Map<String, dynamic>
          >(textInputSpecification, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInterrupt: pulumi.decodeOptionalInput(
        map['allowInterrupt'],
        pulumi.decodeBool,
      ),
      allowedInputTypes: pulumi.decodeOptionalObjectInput(
        map['allowedInputTypes'],
        V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes
            .fromMap,
      ),
      audioAndDtmfInputSpecification: pulumi.decodeOptionalObjectInput(
        map['audioAndDtmfInputSpecification'],
        V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification
            .fromMap,
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      textInputSpecification: pulumi.decodeOptionalObjectInput(
        map['textInputSpecification'],
        V2modelsIntentConfirmationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification
            .fromMap,
      ),
    );
  }
}
