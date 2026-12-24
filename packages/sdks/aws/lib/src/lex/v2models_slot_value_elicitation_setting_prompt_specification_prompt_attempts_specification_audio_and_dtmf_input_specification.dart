// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification_audio_and_dtmf_input_specification_audio_specification.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification_audio_and_dtmf_input_specification_dtmf_specification.dart';

class const V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecification({
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationAudioSpecification?
  >?
  audioSpecification,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationDtmfSpecification?
  >?
  dtmfSpecification,
  required final pulumi.Input<int> startTimeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationAudioSpecification,
            Map<String, dynamic>
          >(audioSpecification, (value) => value.toMap()),
      'dtmfSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationDtmfSpecification,
            Map<String, dynamic>
          >(dtmfSpecification, (value) => value.toMap()),
      'startTimeoutMs': startTimeoutMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioSpecification: pulumi.decodeOptionalObjectInput(
        map['audioSpecification'],
        V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationAudioSpecification
            .fromMap,
      ),
      dtmfSpecification: pulumi.decodeOptionalObjectInput(
        map['dtmfSpecification'],
        V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecificationAudioAndDtmfInputSpecificationDtmfSpecification
            .fromMap,
      ),
      startTimeoutMs: pulumi.decodeInput(
        map['startTimeoutMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
