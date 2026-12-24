// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_slot_value_elicitation_setting_wait_and_continue_specification_continue_response_message_group.dart';

class const V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationContinueResponse({
  /// Whether the user can interrupt a speech response from Amazon Lex.
  final pulumi.Input<bool?>? allowInterrupt,

  /// Configuration blocks for responses that Amazon Lex can send to the user.
  /// Amazon Lex chooses the actual response to send at runtime.
  /// See `messageGroup`.
  final pulumi.Input<
    List<
      V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationContinueResponseMessageGroup
    >?
  >?
  messageGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInterrupt': ?allowInterrupt,
      'messageGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationContinueResponseMessageGroup
            >,
            List<Map<String, dynamic>>
          >(
            messageGroups,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationContinueResponseMessageGroup,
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
      messageGroups: pulumi.decodeOptionalInput(
        map['messageGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsSlotValueElicitationSettingWaitAndContinueSpecificationContinueResponseMessageGroup
              .fromMap,
        ),
      ),
    );
  }
}
