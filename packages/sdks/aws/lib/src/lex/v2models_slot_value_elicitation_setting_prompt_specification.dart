// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_prompt_attempts_specification.dart';

class const V2modelsSlotValueElicitationSettingPromptSpecification({
  final pulumi.Input<bool?>? allowInterrupt,
  required final pulumi.Input<int> maxRetries,
  final pulumi.Input<
    List<V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroup>?
  >?
  messageGroups,
  final pulumi.Input<String?>? messageSelectionStrategy,
  final pulumi.Input<
    List<
      V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecification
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
              V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroup
            >,
            List<Map<String, dynamic>>
          >(
            messageGroups,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'messageSelectionStrategy': ?messageSelectionStrategy,
      'promptAttemptsSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecification
            >,
            List<Map<String, dynamic>>
          >(
            promptAttemptsSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecification,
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
          V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroup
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
          V2modelsSlotValueElicitationSettingPromptSpecificationPromptAttemptsSpecification
              .fromMap,
        ),
      ),
    );
  }
}
