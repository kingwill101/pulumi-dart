// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification_allowed_input_types.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification_audio_and_dtmf_input_specification.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification_text_input_specification.dart';

class const V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecification({
  final pulumi.Input<bool?>? allowInterrupt,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes?
  >?
  allowedInputTypes,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification?
  >?
  audioAndDtmfInputSpecification,
  required final pulumi.Input<String> mapBlockKey,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification?
  >?
  textInputSpecification,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInterrupt': ?allowInterrupt,
      'allowedInputTypes':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes,
            Map<String, dynamic>
          >(allowedInputTypes, (value) => value.toMap()),
      'audioAndDtmfInputSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification,
            Map<String, dynamic>
          >(audioAndDtmfInputSpecification, (value) => value.toMap()),
      'mapBlockKey': mapBlockKey,
      'textInputSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification,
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
        V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAllowedInputTypes
            .fromMap,
      ),
      audioAndDtmfInputSpecification: pulumi.decodeOptionalObjectInput(
        map['audioAndDtmfInputSpecification'],
        V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification
            .fromMap,
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      textInputSpecification: pulumi.decodeOptionalObjectInput(
        map['textInputSpecification'],
        V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationTextInputSpecification
            .fromMap,
      ),
    );
  }
}
