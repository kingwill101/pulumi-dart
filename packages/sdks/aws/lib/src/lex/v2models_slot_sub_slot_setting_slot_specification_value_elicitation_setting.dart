// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_sub_slot_setting_slot_specification_value_elicitation_setting_default_value_specification.dart';
import 'v2models_slot_sub_slot_setting_slot_specification_value_elicitation_setting_prompt_specification.dart';
import 'v2models_slot_sub_slot_setting_slot_specification_value_elicitation_setting_sample_utterance.dart';
import 'v2models_slot_sub_slot_setting_slot_specification_value_elicitation_setting_wait_and_continue_specification.dart';

class const V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSetting({
  /// List of default values for a slot.
  /// See the `defaultValueSpecification` argument reference below.
  final pulumi.Input<
    List<
      V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingDefaultValueSpecification
    >?
  >?
  defaultValueSpecifications,

  /// Prompt that Amazon Lex uses to elicit the slot value from the user.
  /// See the `aws.lex.V2modelsIntent` resource for details on the `promptSpecification` argument reference - they are identical.
  final pulumi.Input<
    V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingPromptSpecification?
  >?
  promptSpecification,
  final pulumi.Input<
    List<
      V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingSampleUtterance
    >?
  >?
  sampleUtterances,

  /// Specifies the prompts that Amazon Lex uses while a bot is waiting for customer input.
  /// See the `waitAndContinueSpecification` argument reference below.
  final pulumi.Input<
    List<
      V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingWaitAndContinueSpecification
    >?
  >?
  waitAndContinueSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValueSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingDefaultValueSpecification
            >,
            List<Map<String, dynamic>>
          >(
            defaultValueSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingDefaultValueSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'promptSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingPromptSpecification,
            Map<String, dynamic>
          >(promptSpecification, (value) => value.toMap()),
      'sampleUtterances':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingSampleUtterance
            >,
            List<Map<String, dynamic>>
          >(
            sampleUtterances,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingSampleUtterance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitAndContinueSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingWaitAndContinueSpecification
            >,
            List<Map<String, dynamic>>
          >(
            waitAndContinueSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingWaitAndContinueSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValueSpecifications: pulumi.decodeOptionalInput(
        map['defaultValueSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingDefaultValueSpecification
              .fromMap,
        ),
      ),
      promptSpecification: pulumi.decodeOptionalObjectInput(
        map['promptSpecification'],
        V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingPromptSpecification
            .fromMap,
      ),
      sampleUtterances: pulumi.decodeOptionalInput(
        map['sampleUtterances'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingSampleUtterance
              .fromMap,
        ),
      ),
      waitAndContinueSpecifications: pulumi.decodeOptionalInput(
        map['waitAndContinueSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotSubSlotSettingSlotSpecificationValueElicitationSettingWaitAndContinueSpecification
              .fromMap,
        ),
      ),
    );
  }
}
