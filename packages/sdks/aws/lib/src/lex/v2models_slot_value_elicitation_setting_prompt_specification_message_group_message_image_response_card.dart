// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_prompt_specification_message_group_message_image_response_card_button.dart';

class const V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupMessageImageResponseCard({
  final pulumi.Input<
    List<
      V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupMessageImageResponseCardButton
    >?
  >?
  buttons,
  final pulumi.Input<String?>? imageUrl,
  final pulumi.Input<String?>? subtitle,
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupMessageImageResponseCardButton
            >,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupMessageImageResponseCardButton,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageUrl': ?imageUrl,
      'subtitle': ?subtitle,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttons: pulumi.decodeOptionalInput(
        map['buttons'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotValueElicitationSettingPromptSpecificationMessageGroupMessageImageResponseCardButton
              .fromMap,
        ),
      ),
      imageUrl: pulumi.decodeOptionalInput(
        map['imageUrl'],
        pulumi.decodeString,
      ),
      subtitle: pulumi.decodeOptionalInput(
        map['subtitle'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
