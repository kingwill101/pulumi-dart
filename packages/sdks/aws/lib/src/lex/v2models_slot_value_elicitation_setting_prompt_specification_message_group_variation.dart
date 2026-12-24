// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group_variation_custom_payload.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group_variation_image_response_card.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group_variation_plain_text_message.dart';
import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group_variation_ssml_message.dart';

class const V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariation({
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationCustomPayload?
  >?
  customPayload,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationImageResponseCard?
  >?
  imageResponseCard,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationPlainTextMessage?
  >?
  plainTextMessage,
  final pulumi.Input<
    V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationSsmlMessage?
  >?
  ssmlMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customPayload':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationCustomPayload,
            Map<String, dynamic>
          >(customPayload, (value) => value.toMap()),
      'imageResponseCard':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationImageResponseCard,
            Map<String, dynamic>
          >(imageResponseCard, (value) => value.toMap()),
      'plainTextMessage':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationPlainTextMessage,
            Map<String, dynamic>
          >(plainTextMessage, (value) => value.toMap()),
      'ssmlMessage':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationSsmlMessage,
            Map<String, dynamic>
          >(ssmlMessage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customPayload: pulumi.decodeOptionalObjectInput(
        map['customPayload'],
        V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationCustomPayload
            .fromMap,
      ),
      imageResponseCard: pulumi.decodeOptionalObjectInput(
        map['imageResponseCard'],
        V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationImageResponseCard
            .fromMap,
      ),
      plainTextMessage: pulumi.decodeOptionalObjectInput(
        map['plainTextMessage'],
        V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationPlainTextMessage
            .fromMap,
      ),
      ssmlMessage: pulumi.decodeOptionalObjectInput(
        map['ssmlMessage'],
        V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupVariationSsmlMessage
            .fromMap,
      ),
    );
  }
}
