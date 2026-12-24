// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2models_intent_initial_response_setting_conditional_default_branch_response_message_group_message.dart';
import 'v2models_intent_initial_response_setting_conditional_default_branch_response_message_group_variation.dart';

class const V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroup({
  /// Configuration block for the primary message that Amazon Lex should send to the user. See `message`.
  final pulumi.Input<
    V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupMessage?
  >?
  message,

  /// Configuration blocks for message variations to send to the user. When variations are defined, Amazon Lex chooses the primary message or one of the variations to send to the user. See `variation`.
  final pulumi.Input<
    List<
      V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupVariation
    >?
  >?
  variations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message':
          ?pulumi.Input.mapOptionalInputValue<
            V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupMessage,
            Map<String, dynamic>
          >(message, (value) => value.toMap()),
      'variations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupVariation
            >,
            List<Map<String, dynamic>>
          >(
            variations,
            (value) =>
                pulumi.Input.encodeList<
                  V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupVariation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptionalObjectInput(
        map['message'],
        V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupMessage
            .fromMap,
      ),
      variations: pulumi.decodeOptionalInput(
        map['variations'],
        (value) => pulumi.decodeObjectList(
          value,
          V2modelsIntentInitialResponseSettingConditionalDefaultBranchResponseMessageGroupVariation
              .fromMap,
        ),
      ),
    );
  }
}
