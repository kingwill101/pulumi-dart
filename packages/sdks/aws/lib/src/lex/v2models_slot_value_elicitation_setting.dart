// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_default_value_specification.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification.dart';
import 'v2models_slot_value_elicitation_setting_sample_utterance.dart';
import 'v2models_slot_value_elicitation_setting_slot_resolution_setting.dart';
import 'v2models_slot_value_elicitation_setting_wait_and_continue_specification.dart';

class const V2modelsSlotValueElicitationSetting({
  /// List of default values for a slot.
  /// See the `defaultValueSpecification` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotValueElicitationSettingDefaultValueSpecification>?
  >?
  defaultValueSpecifications,

  /// Prompt that Amazon Lex uses to elicit the slot value from the user.
  /// See the `aws.lex.V2modelsIntent` resource for details on the `promptSpecification` argument reference - they are identical.
  final pulumi.Input<V2modelsSlotValueElicitationSettingPromptSpecification?>?
  promptSpecification,
  final pulumi.Input<List<V2modelsSlotValueElicitationSettingSampleUtterance>?>?
  sampleUtterances,

  /// Whether the slot is required or optional. Valid values are `Required` or `Optional`.
  required final pulumi.Input<String> slotConstraint,

  /// Information about whether assisted slot resolution is turned on for the slot or not.
  /// See the `slotResolutionSetting` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotValueElicitationSettingSlotResolutionSetting>?
  >?
  slotResolutionSettings,

  /// Specifies the prompts that Amazon Lex uses while a bot is waiting for customer input.
  /// See the `waitAndContinueSpecification` argument reference below.
  final pulumi.Input<
    List<V2modelsSlotValueElicitationSettingWaitAndContinueSpecification>?
  >?
  waitAndContinueSpecifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValueSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotValueElicitationSettingDefaultValueSpecification>,
            List<Map<String, dynamic>>
          >(
            defaultValueSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingDefaultValueSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'promptSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecification,
            Map<String, dynamic>
          >(promptSpecification, (value) => value.toMap()),
      'sampleUtterances':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotValueElicitationSettingSampleUtterance>,
            List<Map<String, dynamic>>
          >(
            sampleUtterances,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingSampleUtterance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slotConstraint': slotConstraint,
      'slotResolutionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2modelsSlotValueElicitationSettingSlotResolutionSetting>,
            List<Map<String, dynamic>>
          >(
            slotResolutionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingSlotResolutionSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'waitAndContinueSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotValueElicitationSettingWaitAndContinueSpecification
            >,
            List<Map<String, dynamic>>
          >(
            waitAndContinueSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingWaitAndContinueSpecification,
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
          V2modelsSlotValueElicitationSettingDefaultValueSpecification.fromMap,
        ),
      ),
      promptSpecification: pulumi.decodeOptionalObjectInput(
        map['promptSpecification'],
        V2modelsSlotValueElicitationSettingPromptSpecification.fromMap,
      ),
      sampleUtterances: pulumi.decodeOptionalInput(
        map['sampleUtterances'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotValueElicitationSettingSampleUtterance.fromMap,
        ),
      ),
      slotConstraint: pulumi.decodeInput(
        map['slotConstraint'],
        pulumi.decodeString,
      ),
      slotResolutionSettings: pulumi.decodeOptionalInput(
        map['slotResolutionSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotValueElicitationSettingSlotResolutionSetting.fromMap,
        ),
      ),
      waitAndContinueSpecifications: pulumi.decodeOptionalInput(
        map['waitAndContinueSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotValueElicitationSettingWaitAndContinueSpecification
              .fromMap,
        ),
      ),
    );
  }
}
