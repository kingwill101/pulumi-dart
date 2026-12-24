// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_wait_and_continue_specification_still_waiting_response_message_group_message_image_response_card_button.dart';

class const V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationStillWaitingResponseMessageGroupMessageImageResponseCard({
  final pulumi.Input<
    List<
      V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationStillWaitingResponseMessageGroupMessageImageResponseCardButton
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
              V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationStillWaitingResponseMessageGroupMessageImageResponseCardButton
            >,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationStillWaitingResponseMessageGroupMessageImageResponseCardButton,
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
          V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationStillWaitingResponseMessageGroupMessageImageResponseCardButton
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
